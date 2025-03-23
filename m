From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/release-notes: Added note about Kafka/Zookeeper deprecation.
Date: Sun, 23 Mar 2025 17:09:11 +0000
Message-ID: <392450.patch.e627058207a2@nixpkgs.nixlore.dev>
In-Reply-To: <392450@nixpkgs.nixlore.dev>
References: <392450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392450/commits/e627058207a24d47b8411cc8a892d6ba4772510b
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2505.section.md | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
index e386ead66797..690bc7a68487 100644
--- a/doc/release-notes/rl-2505.section.md
+++ b/doc/release-notes/rl-2505.section.md
@@ -40,6 +40,11 @@
 
 - Default ICU version updated from 74 to 76
 
+- Apache Kafka was updated to `>= 4.0.0`. Please note that this is the first release which operates
+  entirely without Apache ZooKeeper support, and all clusters need to be migrated to KRaft mode. See
+  the [release announcement](https://kafka.apache.org/blog#apache_kafka_400_release_announcement)
+  for more details.
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 ### Titanium removed {#sec-nixpkgs-release-25.05-incompatibilities-titanium-removed}
