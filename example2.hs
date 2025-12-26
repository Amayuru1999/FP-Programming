module Main where

import Text.Printf (printf)

-- Pure function: compound interest compounded annually
compoundAmount :: Double -> Double -> Int -> Double
compoundAmount p r n = p * (1 + r) ** fromIntegral n

main :: IO ()
main = do
  putStrLn "Enter principal amount (p):"
  pStr <- getLine
  let p = read pStr :: Double

  putStrLn "Enter annual interest rate as decimal (r) (e.g., 0.05 for 5%):"
  rStr <- getLine
  let r = read rStr :: Double

  putStrLn "Enter number of years (n):"
  nStr <- getLine
  let n = read nStr :: Int

  let total = compoundAmount p r n
  printf "Total amount after %d years: %.2f\n" n total
