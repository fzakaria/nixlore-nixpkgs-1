From: "Rahul Rameshbabu" <rrameshbabu@nvidia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] {gpauth,gpclient}: Add m1dugh as a maintainer
Date: Wed, 13 Nov 2024 22:47:02 +0000
Message-ID: <355768.patch.d686cec7d72c@nixpkgs.nixlore.dev>
In-Reply-To: <355768@nixpkgs.nixlore.dev>
References: <355768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355768/commits/d686cec7d72cdcc60d9d75ddae423747cd2f6540
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1dugh has contributed a lot in #350777. The upstream state of the GUI
component combined with the paid licensing model has made it daunting to
consider integrating into nixpkgs. Instead, add @m1dugh as a co-maintainer
for the existing v2 packages.

Signed-off-by: Rahul Rameshbabu <sergeantsagara@protonmail.com>
---
 pkgs/by-name/gp/gpauth/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gp/gpauth/package.nix b/pkgs/by-name/gp/gpauth/package.nix
index c54be41b2f06..43f59252de7f 100644
--- a/pkgs/by-name/gp/gpauth/package.nix
+++ b/pkgs/by-name/gp/gpauth/package.nix
@@ -45,6 +45,9 @@ rustPlatform.buildRustPackage rec {
     '';
     homepage = "https://github.com/${src.owner}/${src.repo}";
     license = with licenses; [ gpl3Only ];
-    maintainers = with maintainers; [ binary-eater ];
+    maintainers = with maintainers; [
+      binary-eater
+      m1dugh
+    ];
   };
 }
