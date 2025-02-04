From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cassandra_3_11: 3.11.12 -> 3.11.18
Date: Tue, 04 Feb 2025 18:58:16 +0000
Message-ID: <379398.patch.70af6304883a@nixpkgs.nixlore.dev>
In-Reply-To: <379398@nixpkgs.nixlore.dev>
References: <379398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379398/commits/70af6304883a2baf8b9cae0679e7f6c5bb06ea2a
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-23015.

Changes:
https://github.com/apache/cassandra/blob/cassandra-3.11.18/CHANGES.txt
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
