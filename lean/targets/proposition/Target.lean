import Mathlib

/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.

The tiling predicate adapts Erdos634.Triangle.IsCongruentTriangleTileable
from Formal Conjectures (commit 9bc65daced6ad17f08f3fada894af359ce75c38b),
via the frozen nineteen-tile, side-120, and minimum-1440 targets.
-/

private abbrev E634Plane := EuclideanSpace ℝ (Fin 2)

private abbrev E634Triangle := Affine.Triangle ℝ E634Plane

private noncomputable def E634SideLengths (triangle : E634Triangle) : Multiset ℝ :=
  {dist (triangle.points 0) (triangle.points 1),
   dist (triangle.points 1) (triangle.points 2),
   dist (triangle.points 2) (triangle.points 0)}

private def E634Point (u v : ℝ) : E634Plane :=
  WithLp.toLp 2 (V := Fin 2 → ℝ) ![u, v]

/-- The closed ideal trapezoid with short base `x` and legs `l`, for positive lengths. -/
private noncomputable def E634IdealTrapezoid (x l : ℝ) : Set E634Plane :=
  let height := l * Real.sqrt 3 / 2
  let vertices : Fin 4 → E634Plane :=
    ![E634Point 0 0, E634Point (x + l) 0,
      E634Point (x + l / 2) height, E634Point (l / 2) height]
  convexHull ℝ (Set.range vertices)

private def E634IdealTrapezoidTileable (a b c : ℕ) (x l : ℝ) : Prop :=
  ∃ tiles : Finset E634Triangle,
    (∀ tile ∈ tiles,
      E634SideLengths tile = ({(a : ℝ), (b : ℝ), (c : ℝ)} : Multiset ℝ)) ∧
    (∀ first ∈ tiles, ∀ second ∈ tiles,
      first ≠ second → first.interior ∩ second.interior = ∅) ∧
    (⋃ tile ∈ tiles, tile.closedInterior) = E634IdealTrapezoid x l

/-- Zhang's Conjecture 5 in arXiv:2512.22696v1, p. 15, with the leg length
as the second parameter as in Section 2.2, pp. 3–4. -/
def wishpool_target_prop : Prop :=
  ∀ a b c : ℕ,
    0 < a → 0 < b → 0 < c →
    Nat.Coprime a b → Nat.Coprime a c → Nat.Coprime b c →
    c ^ 2 = a ^ 2 + b ^ 2 + a * b →
    ∀ x l : ℝ, 0 < x → 0 < l →
      (E634IdealTrapezoidTileable a b c x l ↔
        x > (c : ℝ) ^ 2 - (a : ℝ) - (b : ℝ) ∧
          ∃ k : ℤ, l = (k : ℝ) * ((a : ℝ) * (b : ℝ)))
