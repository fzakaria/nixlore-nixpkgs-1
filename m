From: "Niklas Halonen" <niklas.halonen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leanblueprint: add to all-packages.nix
Date: Fri, 09 Aug 2024 16:55:59 +0000
Message-ID: <333497.patch.60f5c8361268@nixpkgs.nixlore.dev>
In-Reply-To: <333497@nixpkgs.nixlore.dev>
References: <333497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333497/commits/60f5c8361268d768d292ca81675d79f3871c8088
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e405c212cbf32805d5aedc3339bfd8cdef06a506)
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7dd71e548a11..dbdcc5b8cd3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10107,6 +10107,8 @@ with pkgs;
 
   l3afpad = callPackage ../applications/editors/l3afpad { };
 
+  leanblueprint = with python3Packages; toPythonApplication leanblueprint;
+
   leanify = callPackage ../tools/misc/leanify { };
 
   leatherman = callPackage ../development/libraries/leatherman { };
