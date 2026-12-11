From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] fluxcd-operator: enable structuredAttrs
Date: Fri, 11 Dec 2026 20:39:11 +0000
Message-ID: <601020.patch.94dd86c7889b@nixpkgs.nixlore.dev>
In-Reply-To: <601020@nixpkgs.nixlore.dev>
References: <601020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601020/commits/94dd86c7889b80ee5e95c2e014e1ca0c7da05cb7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211203911.c9BHAU6ydH268q6Ya4SNR9acqIDy4d5eWNExpAxYya4@z>

---
 pkgs/by-name/fl/fluxcd-operator/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/fluxcd-operator/package.nix b/pkgs/by-name/fl/fluxcd-operator/package.nix
index 3b1de7601c8e..a3d6342ebfb5 100644
--- a/pkgs/by-name/fl/fluxcd-operator/package.nix
+++ b/pkgs/by-name/fl/fluxcd-operator/package.nix
@@ -19,6 +19,7 @@ buildGoModule (finalAttrs: {
   };
 
   vendorHash = "sha256-9iDxoWnizmTQ4FqxjlGPQO8Au2FxIdcgggtP+3dTOaU=";
+  __structuredAttrs = true;
 
   ldflags = [
     "-s"
