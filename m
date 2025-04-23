From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] litefs: 0.5.11 -> 0.5.14
Date: Wed, 23 Apr 2025 01:52:12 +0000
Message-ID: <400986.patch.cb201672417b@nixpkgs.nixlore.dev>
In-Reply-To: <400986@nixpkgs.nixlore.dev>
References: <400986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400986/commits/cb201672417be47d505aefb534cdd3ff7ecb22e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/litefs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/litefs/package.nix b/pkgs/by-name/li/litefs/package.nix
index 5277cda5c178..83226ec9b449 100644
--- a/pkgs/by-name/li/litefs/package.nix
+++ b/pkgs/by-name/li/litefs/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "litefs";
-  version = "0.5.11";
+  version = "0.5.14";
 
   src = fetchFromGitHub {
     owner = "superfly";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-I12bKImZkvAMyfwb6r/NxE+BcUk+SalN+cIDXP0q4xA=";
+    sha256 = "sha256-URwHnOvvz/UnrxoFIuUYpw10uPHgxQf9LPO1xECixDE=";
   };
 
-  vendorHash = "sha256-FcYPe4arb+jbxj4Tl6bRRAnkEvw0rkECIo8/zC79lOA=";
+  vendorHash = "sha256-i0gYhPwcs3dfWy6GANlUl1Nc+dXD8KuAT71FATwxpDo=";
 
   subPackages = [ "cmd/litefs" ];
 
