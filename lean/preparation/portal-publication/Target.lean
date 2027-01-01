import Mathlib

def isExcludedSquareColor (array : Nat → Nat → Nat) (x y shade : Nat) : Prop :=
  ∃ side : Nat, 0 < side ∧ side ≤ x ∧ side ≤ y ∧
    array (x - side) (y - side) = shade ∧
    array (x - side) y = shade ∧
    array x (y - side) = shade

def followsGreedySquareRule (array : Nat → Nat → Nat) : Prop :=
  ∀ x y, IsLeast {shade : Nat | ¬ isExcludedSquareColor array x y shade} (array x y)

def firstDiagonalColor (array : Nat → Nat → Nat) (shade index : Nat) : Prop :=
  array index index = shade ∧ ∀ earlier < index, array earlier earlier ≠ shade

def wishpool_target_prop : Prop :=
  ∀ array : Nat → Nat → Nat, followsGreedySquareRule array →
    ∀ shade, ∃ index, firstDiagonalColor array shade index
