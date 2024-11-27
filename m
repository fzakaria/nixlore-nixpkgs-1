From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_apacheKafka:_3.8.0_=E2=86=92_3.8.1?=
Date: Wed, 27 Nov 2024 11:56:53 +0000
Message-ID: <359557.patch.7251e3875f7b@nixpkgs.nixlore.dev>
In-Reply-To: <359557@nixpkgs.nixlore.dev>
References: <359557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359557/commits/7251e3875f7b7f4e5e8eafc0ffe401316b45a678
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/apache-kafka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
index 1e9435b8598f..bdb24ac39f0a 100644
--- a/pkgs/servers/apache-kafka/default.nix
+++ b/pkgs/servers/apache-kafka/default.nix
@@ -3,9 +3,9 @@
 let
   versionMap = {
     "3_8" = {
-      kafkaVersion = "3.8.0";
+      kafkaVersion = "3.8.1";
       scalaVersion = "2.13";
-      sha256 = "sha256-4Cl8xv2wnvnZkFdRsl0rYpwXUo+GKbYFYe7/h84pCZw=";
+      sha256 = "sha256-IhdChtYMqmKyVQbEhpRLxuBNjLLS8VCD0v60gjl3i2I=";
       jre = jdk17_headless;
       nixosTest = nixosTests.kafka.kafka_3_8;
     };
