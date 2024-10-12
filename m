From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifi8: 8.4.62 -> 8.5.6
Date: Sat, 12 Oct 2024 19:48:05 +0000
Message-ID: <348139.patch.b50821d0b461@nixpkgs.nixlore.dev>
In-Reply-To: <348139@nixpkgs.nixlore.dev>
References: <348139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348139/commits/b50821d0b4619f035679264eddd31e5970406128
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/unifi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/unifi/default.nix b/pkgs/servers/unifi/default.nix
index f207737ed080..4875e072ca82 100644
--- a/pkgs/servers/unifi/default.nix
+++ b/pkgs/servers/unifi/default.nix
@@ -47,8 +47,8 @@ in rec {
   # see https://community.ui.com/releases / https://www.ui.com/download/unifi
 
   unifi8 = generic {
-    version = "8.4.62";
-    suffix = "-i3q2j125cz";
-    sha256 = "sha256-7qEk6zpihJfgxCoVa8fVSMZN87sHG5XhWpuZoBvB5QU=";
+    version = "8.5.6";
+    suffix = "-1x29lm155t";
+    sha256 = "sha256-ZpCoE8OPb3FcKzf7Nurf9q+g2BpbjZcp1LvWOsV/tpA=";
   };
 }
