From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cassandra: 4.1.7 -> 4.1.8
Date: Fri, 21 Mar 2025 18:39:12 +0000
Message-ID: <391917.patch.de36e226439a@nixpkgs.nixlore.dev>
In-Reply-To: <391917@nixpkgs.nixlore.dev>
References: <391917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391917/commits/de36e226439afad7adea86d160461349d4dd4ca1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-24860, CVE-2025-23015 and CVE-2024-27137.

Changes:
https://github.com/apache/cassandra/blob/cassandra-4.1.8/CHANGES.txt
(cherry picked from commit ae348a66f11f909ce74e6f390de6f6726a033cc2)
---
 pkgs/servers/nosql/cassandra/4.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/cassandra/4.json b/pkgs/servers/nosql/cassandra/4.json
index 00321c9df8e1..adff55e01ad1 100644
--- a/pkgs/servers/nosql/cassandra/4.json
+++ b/pkgs/servers/nosql/cassandra/4.json
@@ -1,4 +1,4 @@
 {
-  "version": "4.1.7",
-  "sha256": "0qnsz1zvjs1ax9p58g5b8bf3xyjg47sskkcb9nfafp6nzfdy0a2w"
+  "version": "4.1.8",
+  "sha256": "sha256-jsMCNuHxTzPki3lYQ5QiRw+Y8JtVJ+8FyAfeQpf4lyE="
 }
