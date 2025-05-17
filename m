From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/nix: 2.24 -> 2.28
Date: Sat, 17 May 2025 20:54:33 +0000
Message-ID: <408130.patch.b9176e15ca0d@nixpkgs.nixlore.dev>
In-Reply-To: <408130@nixpkgs.nixlore.dev>
References: <408130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408130/commits/b9176e15ca0d10f01b36c7dde12b4c79e531878d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 529143f3d77dff5e1545388c791b2232cf602658)
---
 ci/eval/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/eval/default.nix b/ci/eval/default.nix
index fff771054450..d46d0f9a759d 100644
--- a/ci/eval/default.nix
+++ b/ci/eval/default.nix
@@ -31,7 +31,7 @@ let
       );
     };
 
-  nix = nixVersions.nix_2_24;
+  nix = nixVersions.latest;
 
   supportedSystems = builtins.fromJSON (builtins.readFile ../supportedSystems.json);
 
