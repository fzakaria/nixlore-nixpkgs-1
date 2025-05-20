From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] k3s: better util-linux patch url
Date: Tue, 20 May 2025 06:52:50 +0000
Message-ID: <408972.patch.d0764b7e968c@nixpkgs.nixlore.dev>
In-Reply-To: <408972@nixpkgs.nixlore.dev>
References: <408972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408972/commits/d0764b7e968c6f96e08f24aae3b087c881be75b3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit is in master so we don't need to point to the pull request
---
 pkgs/applications/networking/cluster/k3s/builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index e31d6203bc5f..8cbb824230f0 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -339,7 +339,7 @@ let
     patches =
       prev.patches or [ ]
       ++ lib.singleton (fetchpatch {
-        url = "https://github.com/util-linux/util-linux/pull/3479.patch";
+        url = "https://github.com/util-linux/util-linux/commit/7dbfe31a83f45d5aef2b508697e9511c569ffbc8.patch";
         hash = "sha256-bJqpZiPli5Pm/XpDA445Ab5jesXrlcnaO6e4V0B3rSw=";
       });
   });
