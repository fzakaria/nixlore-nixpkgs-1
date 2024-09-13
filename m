From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifi8: 8.4.59 -> 8.4.62
Date: Fri, 13 Sep 2024 21:22:34 +0000
Message-ID: <341671.patch.474e47c1644d@nixpkgs.nixlore.dev>
In-Reply-To: <341671@nixpkgs.nixlore.dev>
References: <341671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341671/commits/474e47c1644d02b8e4b8ff7cf8d399f1daef50e5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8abb5c21ef64be2ea2c7ebc18c26b4bccfdf00e7)
---
 pkgs/servers/unifi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/unifi/default.nix b/pkgs/servers/unifi/default.nix
index d42b076aad68..1c7684f273a9 100644
--- a/pkgs/servers/unifi/default.nix
+++ b/pkgs/servers/unifi/default.nix
@@ -54,8 +54,8 @@ in rec {
   };
 
   unifi8 = generic {
-    version = "8.4.59";
-    suffix = "-y2b2oj1o96";
-    sha256 = "sha256-VwRvU+IHJs6uThdWF0uOqxz4cegBykYzB/fD0/AGPaM=";
+    version = "8.4.62";
+    suffix = "-i3q2j125cz";
+    sha256 = "sha256-7qEk6zpihJfgxCoVa8fVSMZN87sHG5XhWpuZoBvB5QU=";
   };
 }
