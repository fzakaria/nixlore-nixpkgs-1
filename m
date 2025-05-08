From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yojimbo: 1.2.3 -> 1.2.5
Date: Thu, 08 May 2025 21:59:37 +0000
Message-ID: <405386.patch.f7bf00adec9e@nixpkgs.nixlore.dev>
In-Reply-To: <405386@nixpkgs.nixlore.dev>
References: <405386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405386/commits/f7bf00adec9ecae78cb003b2fb016bd577c9d732
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yojimbo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yo/yojimbo/package.nix b/pkgs/by-name/yo/yojimbo/package.nix
index 287de4a052bc..b050a9a3e500 100644
--- a/pkgs/by-name/yo/yojimbo/package.nix
+++ b/pkgs/by-name/yo/yojimbo/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "yojimbo";
-  version = "1.2.3";
+  version = "1.2.5";
 
   src = fetchFromGitHub {
     owner = "mas-bandwidth";
     repo = "yojimbo";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-GMYkWQTwHm7fGRSTIt2phv01CjEcw0l4iPQD4uTQ5yM=";
+    sha256 = "sha256-aw+ijRpFOLV/EwW8PdEhSQQRddfcYjD54JC1F4nvREQ=";
   };
 
   nativeBuildInputs = [
