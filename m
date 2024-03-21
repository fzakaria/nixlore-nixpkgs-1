From: "Daniel Sidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/ti/tigerbeetle/package.nix
Date: Thu, 21 Mar 2024 03:27:23 +0000
Message-ID: <297607.patch.914a4f3fad46@nixpkgs.nixlore.dev>
In-Reply-To: <297607@nixpkgs.nixlore.dev>
References: <297607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297607/commits/914a4f3fad46a307d9375811e956e8021f4cc580
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: a-n-n-a-l-e-e <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
---
 pkgs/by-name/ti/tigerbeetle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tigerbeetle/package.nix b/pkgs/by-name/ti/tigerbeetle/package.nix
index b32cbf962c59..80bc95123362 100644
--- a/pkgs/by-name/ti/tigerbeetle/package.nix
+++ b/pkgs/by-name/ti/tigerbeetle/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-3+uCMoOnyvI//ltEaqTIXytUxxgJrfMnFly11WCh66Q=";
   };
 
-  TIGERBEETLE_RELEASE = finalAttrs.version;
+  env.TIGERBEETLE_RELEASE = finalAttrs.version;
 
   nativeBuildInputs = [ custom_zig_hook ];
 
