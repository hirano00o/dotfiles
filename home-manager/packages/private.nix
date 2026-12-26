{ pkgs, hb }:
with pkgs;
[
  hb.packages.${pkgs.system}.default
  go-mockery
  discord
  orbstack
  bitwarden-desktop
  cloudflared
  scrcpy
  ffmpeg
  slack
  zoom-us
  antigravity-cli
  cf

  # kubernetes tools
  kubernetes-helm
  kustomize
  kubeseal
  fluxcd
]
++ lib.optionals stdenv.hostPlatform.isDarwin [
  (pkgs.brewCasks.google-gemini.overrideAttrs (old: {
    src = fetchurl {
      url = builtins.head old.src.urls;
      hash = "sha256-NzkCN+OOS7tWVJ1f70p2vKnZku3iR+PNsOKKPrpvtQY=";
    };
  }))
  pkgs.brewCasks.claude-duet
]
