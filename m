From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/35] cosmic-sound-theme: 1.11.0 -> 1.12.0
Date: Wed, 09 Dec 2026 11:20:45 +0000
Message-ID: <599787.patch.fb280decb64c@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/fb280decb64c924a849f528102c1d9ad72e94620
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112045.Y_D0TsTPPhAXZOSUjdiZNu2kBx6U0uyLVfBkpb_dfWM@z>

Diff: https://github.com/pop-os/cosmic-sound-theme/compare/epoch-1.11.0...epoch-1.12.0
(cherry picked from commit c1034ed1d99fa9b7023aca3cc35be2fadeb01eed)
---
 pkgs/by-name/co/cosmic-sound-theme/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-sound-theme/package.nix b/pkgs/by-name/co/cosmic-sound-theme/package.nix
index ec813d29f1cb..fe65d05eca07 100644
--- a/pkgs/by-name/co/cosmic-sound-theme/package.nix
+++ b/pkgs/by-name/co/cosmic-sound-theme/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cosmic-sound-theme";
-  version = "1.11.0";
+  version = "1.12.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
