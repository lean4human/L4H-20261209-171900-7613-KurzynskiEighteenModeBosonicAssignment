-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Contextuality.EighteenModeBosonicAssignmentParity

open D5.S3.Quantum.Contextuality.EighteenModeBosonicAssignmentParity

theorem wishpool_solution : wishpool_target_prop := by
  refine ⟨3, by decide, ?_⟩
  rintro ⟨occupation, hOccupation⟩
  change IsNoncontextualAssignment 3 occupation at hOccupation
  exact (by decide : ¬ Even (3 : ℕ)) ((result 3).mp ⟨occupation, hOccupation⟩)
