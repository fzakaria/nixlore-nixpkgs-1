From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cassandra_3_11: 3.11.12 -> 3.11.18
Date: Fri, 21 Mar 2025 18:39:13 +0000
Message-ID: <391917.patch.0aab3dc0efac@nixpkgs.nixlore.dev>
In-Reply-To: <391917@nixpkgs.nixlore.dev>
References: <391917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391917/commits/0aab3dc0efac57fa2b90bac7e2e4fe5b149b26e9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-23015.

Changes:
https://github.com/apache/cassandra/blob/cassandra-3.11.18/CHANGES.txt
(cherry picked from commit 70af6304883a2baf8b9cae0679e7f6c5bb06ea2a)
---
 pkgs/servers/nosql/cassandra/3.11.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/cassandra/3.11.json b/pkgs/servers/nosql/cassandra/3.11.json
index e47f78b7baf8..33fc2c310c43 100644
--- a/pkgs/servers/nosql/cassandra/3.11.json
+++ b/pkgs/servers/nosql/cassandra/3.11.json
@@ -1,4 +1,4 @@
 {
-  "version": "3.11.12",
-  "sha256": "16j58l7r47qrfh8q7fm92y935ykgvnbj3qn984c42qda15x92hkw"
+  "version": "3.11.18",
+  "sha256": "sha256-eb9+d1nVQ1mMKY9+O0f1gIIlpxQ8FYQeAU4/Msad5Ro="
 }
