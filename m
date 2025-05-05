From: "Tatesa Uradnik" <taduradnik@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] style: format
Date: Mon, 05 May 2025 14:37:07 +0000
Message-ID: <404387.patch.4826929f61c4@nixpkgs.nixlore.dev>
In-Reply-To: <404387@nixpkgs.nixlore.dev>
References: <404387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404387/commits/4826929f61c438ed6a2cf117aad9791c394b3f74
X-GitHub-Login: janTatesa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
index e2ce9406f7e2..594c1da314f6 100644
--- a/pkgs/shells/nushell/default.nix
+++ b/pkgs/shells/nushell/default.nix
@@ -57,7 +57,7 @@ rustPlatform.buildRustPackage {
     ];
 
   buildNoDefaultFeatures = !withDefaultFeatures;
-  buildFeatures = additionalFeatures ["system-clipboard"];
+  buildFeatures = additionalFeatures [ "system-clipboard" ];
 
   checkPhase = ''
     runHook preCheck
