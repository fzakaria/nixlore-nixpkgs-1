From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zabbix60: 6.0.26 -> 6.0.36
Date: Mon, 23 Dec 2024 10:20:30 +0000
Message-ID: <367600.patch.888768547b77@nixpkgs.nixlore.dev>
In-Reply-To: <367600@nixpkgs.nixlore.dev>
References: <367600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367600/commits/888768547b7725a09fe553b19a0a7c5169ff772a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2024-42327.

Changes:
https://www.zabbix.com/rn/rn6.0.36
https://www.zabbix.com/rn/rn6.0.35
https://www.zabbix.com/rn/rn6.0.34
https://www.zabbix.com/rn/rn6.0.33
https://www.zabbix.com/rn/rn6.0.32
https://www.zabbix.com/rn/rn6.0.31
https://www.zabbix.com/rn/rn6.0.30
https://www.zabbix.com/rn/rn6.0.29
https://www.zabbix.com/rn/rn6.0.28
https://www.zabbix.com/rn/rn6.0.27
(cherry picked from commit de13b1e5c820d0e7e8079395bcfc7bbcbd6ff7f1)
---
 pkgs/servers/monitoring/zabbix/versions.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
index a31be5349612..98e0b4d7903d 100644
--- a/pkgs/servers/monitoring/zabbix/versions.nix
+++ b/pkgs/servers/monitoring/zabbix/versions.nix
@@ -10,8 +10,8 @@ generic: {
     vendorHash = null;
   };
   v60 = generic {
-    version = "6.0.26";
-    hash = "sha256-MIOKe5hqfDecB1oWZKzbFmJCsQLuAGtp21l2WxxVG+g=";
+    version = "6.0.36";
+    hash = "sha256-Ne0OY6NGzTYOn3sDVd+5tfawBu5VBjxNRtlxasubGCk=";
     vendorHash = null;
   };
 
