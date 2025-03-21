From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cassandra_3_0: 3.0.28 -> 3.0.31
Date: Fri, 21 Mar 2025 18:39:14 +0000
Message-ID: <391917.patch.7f634beba5ad@nixpkgs.nixlore.dev>
In-Reply-To: <391917@nixpkgs.nixlore.dev>
References: <391917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391917/commits/7f634beba5ad87fd9670e0463b725ce878a35313
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-23015.

Changes:
https://github.com/apache/cassandra/blob/cassandra-3.0.31/CHANGES.txt
(cherry picked from commit 6b6ddc3c270153330ed38577ba258e83546c6f92)
---
 pkgs/servers/nosql/cassandra/3.0.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/cassandra/3.0.json b/pkgs/servers/nosql/cassandra/3.0.json
index 968edce704b3..298270273093 100644
--- a/pkgs/servers/nosql/cassandra/3.0.json
+++ b/pkgs/servers/nosql/cassandra/3.0.json
@@ -1,4 +1,4 @@
 {
-  "version": "3.0.28",
-  "sha256": "1x06sxzppipi0jg0qvk26iicqwf28y0aik7c732r0yd1vz4vdwq6"
+  "version": "3.0.31",
+  "sha256": "sha256-NKElcojNVjAXusDXGlPeFYOzSrS01hZnk0U+1va4EuQ="
 }
