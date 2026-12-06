import LeanVerify.Transitions
namespace LeanVerify
def rainer_weiss_aiCurvePrice (supply : Nat) : Nat :=
  rainer_weiss_aiInitialPrice + rainer_weiss_aiSlope * supply
end LeanVerify
