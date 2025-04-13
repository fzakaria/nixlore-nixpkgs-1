From: "LordMZTE" <lord@mzte.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twitch-tui: 2.6.18 -> 2.6.19
Date: Sun, 13 Apr 2025 20:16:25 +0000
Message-ID: <398440.patch.7dfb57cdfe81@nixpkgs.nixlore.dev>
In-Reply-To: <398440@nixpkgs.nixlore.dev>
References: <398440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398440/commits/7dfb57cdfe818d8f6a72fe8b48313da8e557dc6f
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Xithrius/twitch-tui/releases/tag/v2.6.19
---
 .../networking/instant-messengers/twitch-tui/default.nix    | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/twitch-tui/default.nix b/pkgs/applications/networking/instant-messengers/twitch-tui/default.nix
index 31aaf069e8e2..7e7438e873ee 100644
--- a/pkgs/applications/networking/instant-messengers/twitch-tui/default.nix
+++ b/pkgs/applications/networking/instant-messengers/twitch-tui/default.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "twitch-tui";
-  version = "2.6.18";
+  version = "2.6.19";
 
   src = fetchFromGitHub {
     owner = "Xithrius";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-uo9QEwSRIJKjWza8dEQXDCMQ/ydKBk/BX2TaVhX+k1M=";
+    hash = "sha256-hA66YcxbQem9ymOu3tGA4biKUCoJ2jKnUSK+9+0P2Eg=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-H/MAbN7wCg74bNWt5xlNaukvGJLYyzuynYtIqxBOcbo=";
+  cargoHash = "sha256-DMUE3sTJEz2AxUctnjm0CkvOqMeAw5urLPZkkHvf9A8=";
 
   nativeBuildInputs = [
     pkg-config
