From: "aktaboot" <akhtaboot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] step-cli: fix hash mismatch
Date: Sun, 10 Nov 2024 17:14:24 +0000
Message-ID: <355019.patch.664b8418a390@nixpkgs.nixlore.dev>
In-Reply-To: <355019@nixpkgs.nixlore.dev>
References: <355019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355019/commits/664b8418a390c0a54cbc4ec81d87b207a6f35302
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think v0.28.0 tag changed, causing a hash mismatch
---
 pkgs/by-name/st/step-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/step-cli/package.nix b/pkgs/by-name/st/step-cli/package.nix
index 39ebf0227d9b..fa210f6f43f6 100644
--- a/pkgs/by-name/st/step-cli/package.nix
+++ b/pkgs/by-name/st/step-cli/package.nix
@@ -16,7 +16,7 @@ buildGoModule {
     owner = "smallstep";
     repo = "cli";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Ha64SLJWJdfVt1T2M6UHyFD/OD8lmUQ0vU8OKjN272Y=";
+    hash = "sha256-noY2ey0dDpbwN7iLMNcp+gYF1iROJyVdJ+otZ66Psec=";
   };
 
   ldflags = [
