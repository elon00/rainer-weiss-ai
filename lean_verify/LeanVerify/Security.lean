import LeanVerify.Invariants
namespace LeanVerify
theorem rainer_weiss_ai_curve_price_nonzero (supply : Nat) :
    rainer_weiss_aiCurvePrice supply > 0 := by
  unfold rainer_weiss_aiCurvePrice rainer_weiss_aiInitialPrice
  omega

theorem rainer_weiss_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : rainer_weiss_aiDisburse st caller amt = none := by
  simp [rainer_weiss_aiDisburse, hAuth]

theorem rainer_weiss_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : rainer_weiss_aiDisburse st caller amt = none := by
  unfold rainer_weiss_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
