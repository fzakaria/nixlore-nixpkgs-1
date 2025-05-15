From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdrview: 0.1.3 -> 0.1.4
Date: Thu, 15 May 2025 12:13:11 +0000
Message-ID: <407338.patch.139fbb4c8d05@nixpkgs.nixlore.dev>
In-Reply-To: <407338@nixpkgs.nixlore.dev>
References: <407338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407338/commits/139fbb4c8d052637212b20605dda0c88a28fe0b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rd/rdrview/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rd/rdrview/package.nix b/pkgs/by-name/rd/rdrview/package.nix
index ad50b473490a..f9e8796b588c 100644
--- a/pkgs/by-name/rd/rdrview/package.nix
+++ b/pkgs/by-name/rd/rdrview/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rdrview";
-  version = "0.1.3";
+  version = "0.1.4";
 
   src = fetchFromGitHub {
     owner = "eafer";
     repo = "rdrview";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-UFHRsaLGa/jv/S+VXtXIMgLuQUPgqbRgD35bBrJyuZA=";
+    hash = "sha256-wYeDtgfq6/W92WguPh9wiFaxR7CWSfLnfqTX1N7eT10=";
   };
 
   buildInputs = [
