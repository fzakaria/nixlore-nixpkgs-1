From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/40] darwin."10.13.6".hfs: Adopt
Date: Fri, 08 Dec 2023 22:33:48 +0000
Message-ID: <273017.patch.f69160ab4800@nixpkgs.nixlore.dev>
In-Reply-To: <273017@nixpkgs.nixlore.dev>
References: <273017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273017/commits/f69160ab48001d10dde753f35a75c588f02f55e8
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-source-releases/hfs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/hfs/default.nix b/pkgs/os-specific/darwin/apple-source-releases/hfs/default.nix
index 093e8525e587..77f5f61b3289 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/hfs/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/hfs/default.nix
@@ -42,6 +42,7 @@ appleDerivation' (if headersOnly then stdenvNoCC else stdenv) {
   meta = {
     # Seems nobody wants its binary, so we didn't implement building.
     broken = !headersOnly;
+    maintainers = with lib.maintainers; [ toonn ];
     platforms = lib.platforms.darwin;
   };
 }
