From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/nix: 2.24 -> 2.28
Date: Sat, 17 May 2025 21:28:52 +0000
Message-ID: <408154.patch.35d5d40e4d3b@nixpkgs.nixlore.dev>
In-Reply-To: <408154@nixpkgs.nixlore.dev>
References: <408154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408154/commits/35d5d40e4d3b5e64c7a32cd990eccc49ac991902
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 529143f3d77dff5e1545388c791b2232cf602658)
(cherry picked from commit b9176e15ca0d10f01b36c7dde12b4c79e531878d)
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
 
