From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] osquery: 5.15.0 -> 5.16.0
Date: Sun, 09 Mar 2025 11:04:43 +0000
Message-ID: <388410.patch.39668d77267d@nixpkgs.nixlore.dev>
In-Reply-To: <388410@nixpkgs.nixlore.dev>
References: <388410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388410/commits/39668d77267d8932e9d6e5b1d09962f0a9045452
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/osquery/osquery/releases/tag/5.16.0
---
 pkgs/tools/system/osquery/info.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/osquery/info.json b/pkgs/tools/system/osquery/info.json
index ebab01e514e3..fa2e3291ad18 100644
--- a/pkgs/tools/system/osquery/info.json
+++ b/pkgs/tools/system/osquery/info.json
@@ -5,9 +5,9 @@
     },
     "osquery": {
         "fetchSubmodules": true,
-        "hash": "sha256-ZEFdsdXf7a+lj79QtfjpfOKPt01C40lcdK5TAocjVmE=",
+        "hash": "sha256-Q5KiPqkyciuC5vlgBuY9ObRnDhM7Xhq6Oe5GbtatH/s=",
         "owner": "osquery",
         "repo": "osquery",
-        "rev": "5.15.0"
+        "rev": "5.16.0"
     }
 }
