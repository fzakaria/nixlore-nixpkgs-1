From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flameshot: 12.1.0-unstable-2025-04-07 -> 12.1.0-unstable-2025-05-04
Date: Mon, 05 May 2025 12:23:27 +0000
Message-ID: <404356.patch.7747145ad7c2@nixpkgs.nixlore.dev>
In-Reply-To: <404356@nixpkgs.nixlore.dev>
References: <404356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404356/commits/7747145ad7c2637d423a69822c5acabec8567faf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flameshot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix
index 05e30e487e8d..f2f45f70f53f 100644
--- a/pkgs/by-name/fl/flameshot/package.nix
+++ b/pkgs/by-name/fl/flameshot/package.nix
@@ -19,13 +19,13 @@ assert stdenv.hostPlatform.isDarwin -> (!enableWlrSupport);
 stdenv.mkDerivation {
   pname = "flameshot";
   # wlr screenshotting is currently only available on unstable version (>12.1.0)
-  version = "12.1.0-unstable-2025-04-07";
+  version = "12.1.0-unstable-2025-05-04";
 
   src = fetchFromGitHub {
     owner = "flameshot-org";
     repo = "flameshot";
-    rev = "63a4ab669bba83bdde878963df80a3c4e9331e21";
-    hash = "sha256-+DwWiO41pck3FedtAeTWmshBwQyYNlACCK4M5qhxsas=";
+    rev = "f4cde19c63473f8fadd448ad2056c22f0f847f34";
+    hash = "sha256-B/piB8hcZR11vnzvue/1eR+SFviTSGJoek1w4abqsek=";
   };
 
   patches = [
