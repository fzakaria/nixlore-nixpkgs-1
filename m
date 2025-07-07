From: "SpiritLooper" <52284127+SpiritLooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webex: 45.2.0.31846 -> 45.6.1.32593
Date: Mon, 07 Jul 2025 12:14:40 +0000
Message-ID: <423187.patch.57de9374eaca@nixpkgs.nixlore.dev>
In-Reply-To: <423187@nixpkgs.nixlore.dev>
References: <423187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423187/commits/57de9374eacaad09285b6f81e255652e2ec91179
X-GitHub-Login: SpiritLooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webex/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index 3e0d5e4e3929..4e78bd12d6d5 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -57,11 +57,11 @@
 
 stdenv.mkDerivation rec {
   pname = "webex";
-  version = "45.2.0.31846";
+  version = "45.6.1.32593";
 
   src = fetchurl {
-    url = "https://binaries.webex.com/WebexDesktop-Ubuntu-Gold/20250225153039/Webex_ubuntu.7z";
-    sha256 = "88b6031d3ea885b750a9e44e3f7b98634e3ecdfb5ca1672ea840ea16a97386ab";
+    url = "https://binaries.webex.com/WebexDesktop-Ubuntu-Gold/20250617170507/Webex_ubuntu.7z";
+    sha256 = "a024d8b9c40309a291d2070123935077579ae5aa9b60366e7aaa52fa818122b0";
   };
 
   nativeBuildInputs = [
