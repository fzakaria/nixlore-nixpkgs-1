From: "SpiritLooper" <52284127+SpiritLooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webex: 44.10.2.31237 -> 45.2.0.31846
Date: Fri, 07 Mar 2025 14:34:15 +0000
Message-ID: <387923.patch.db65b8a2da3e@nixpkgs.nixlore.dev>
In-Reply-To: <387923@nixpkgs.nixlore.dev>
References: <387923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387923/commits/db65b8a2da3ece84622e781004859556ad0d5384
X-GitHub-Login: SpiritLooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4007017348328605021c1eff0a0ba87f80dcd0e8)
---
 pkgs/by-name/we/webex/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index 2b75099689f1..e3e2f3e26438 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -57,11 +57,11 @@
 
 stdenv.mkDerivation rec {
   pname = "webex";
-  version = "44.10.2.31237";
+  version = "45.2.0.31846";
 
   src = fetchurl {
-    url = "https://binaries.webex.com/WebexDesktop-Ubuntu-Gold/20241119143249/Webex_ubuntu.7z";
-    sha256 = "27eb0d86fec8e6316a16913e44caed2d452b0397f188479b2e1c3d80f2d4d84e";
+    url = "https://binaries.webex.com/WebexDesktop-Ubuntu-Gold/20250225153039/Webex_ubuntu.7z";
+    sha256 = "88b6031d3ea885b750a9e44e3f7b98634e3ecdfb5ca1672ea840ea16a97386ab";
   };
 
   nativeBuildInputs = [
