From: "DCsunset" <DCsunset@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] step-cli: fix build
Date: Sun, 10 Nov 2024 16:12:24 +0000
Message-ID: <355009.patch.baa0af078108@nixpkgs.nixlore.dev>
In-Reply-To: <355009@nixpkgs.nixlore.dev>
References: <355009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355009/commits/baa0af078108cd9d73c37ee06c6dfa1026c137f4
X-GitHub-Login: DCsunset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
