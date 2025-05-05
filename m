From: "Tatesa Uradnik" <taduradnik@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nushell: add system-clipboard to compile features
Date: Mon, 05 May 2025 14:37:05 +0000
Message-ID: <404387.patch.92737eabaa66@nixpkgs.nixlore.dev>
In-Reply-To: <404387@nixpkgs.nixlore.dev>
References: <404387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404387/commits/92737eabaa667defd4f01ad9e7ab224aed67eb1e
X-GitHub-Login: janTatesa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
index 609e71efca8a..13d7afb64ff1 100644
--- a/pkgs/shells/nushell/default.nix
+++ b/pkgs/shells/nushell/default.nix
@@ -63,7 +63,7 @@ rustPlatform.buildRustPackage {
     ];
 
   buildNoDefaultFeatures = !withDefaultFeatures;
-  buildFeatures = additionalFeatures [ ];
+  buildFeatures = additionalFeatures ["system-clipboard"];
 
   checkPhase = ''
     runHook preCheck
