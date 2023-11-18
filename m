From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixfmt: 0.5.0 -> 0.6.0
Date: Sat, 18 Nov 2023 22:53:55 +0000
Message-ID: <268392.patch.f9a64f4a0635@nixpkgs.nixlore.dev>
In-Reply-To: <268392@nixpkgs.nixlore.dev>
References: <268392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268392/commits/f9a64f4a0635b13e37439700b29bd476c3c592f5
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 5138bf296570..874adf8375e1 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -214456,8 +214456,8 @@ self: {
      }:
      mkDerivation {
        pname = "nixfmt";
-       version = "0.5.0";
-       sha256 = "0rxi8zrd2xr72w673nvgnhb0g3r7rssc1ahlhz8rmdpc6c1a82wl";
+       version = "0.6.0";
+       sha256 = "XwJ2A1Hzg4pznlWhxm1heCvinJgfBC5ZCTcaLC5D70k=";
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [
