From: "SpiritLooper" <52284127+SpiritLooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webex: 44.8.0.30404 -> 44.10.2.31237
Date: Thu, 23 Jan 2025 07:42:35 +0000
Message-ID: <376036.patch.970d5cd9b4a8@nixpkgs.nixlore.dev>
In-Reply-To: <376036@nixpkgs.nixlore.dev>
References: <376036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376036/commits/970d5cd9b4a86184dd5689104203bbcca1ce32e5
X-GitHub-Login: SpiritLooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webex/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index 0604bf8f4755..278cb1551dc4 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -57,11 +57,11 @@
 
 stdenv.mkDerivation rec {
   pname = "webex";
-  version = "44.8.0.30404";
+  version = "44.10.2.31237";
 
   src = fetchurl {
-    url = "https://binaries.webex.com/WebexDesktop-Ubuntu-Gold/20240806164911/Webex_ubuntu.7z";
-    sha256 = "770067b495fcc3b376d77de65371f4196d0f1a0d718b84928d24aa6ea752d29b";
+    url = "https://binaries.webex.com/WebexDesktop-Ubuntu-Gold/20241119143249/Webex_ubuntu.7z";
+    sha256 = "27eb0d86fec8e6316a16913e44caed2d452b0397f188479b2e1c3d80f2d4d84e";
   };
 
   nativeBuildInputs = [
