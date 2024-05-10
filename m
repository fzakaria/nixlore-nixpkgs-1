From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_39/76]_apacheKafka:_3.7.0_=E2=86=92_3.7.1?=
Date: Fri, 10 May 2024 23:53:38 +0000
Message-ID: <310701.patch.4bedc9125409@nixpkgs.nixlore.dev>
In-Reply-To: <310701@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701/commits/4bedc9125409b17195f78f44d40508ade25a9678
X-GitHub-Login: bwkam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/apache-kafka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
index 70445612115f..fd7cd084a60b 100644
--- a/pkgs/servers/apache-kafka/default.nix
+++ b/pkgs/servers/apache-kafka/default.nix
@@ -3,9 +3,9 @@
 let
   versionMap = {
     "3_7" = {
-      kafkaVersion = "3.7.0";
+      kafkaVersion = "3.7.1";
       scalaVersion = "2.13";
-      sha256 = "sha256-ZfJuWTe7t23+eN+0FnMN+n4zeLJ+E/0eIE8aEJm/r5w=";
+      sha256 = "sha256-YqyuShQ92YPcfrSATVdEugxQsZm1CPWZ7wAQIOJVj8k=";
       jre = jdk17_headless;
     };
     "3_6" = {
