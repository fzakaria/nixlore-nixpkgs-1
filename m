From: "Sarah Brofeldt" <sarah@qtr.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] apacheKafka: 3.5.0 -> 3.5.2
Date: Wed, 07 Feb 2024 18:01:24 +0000
Message-ID: <287036.patch.e63e9271bb7e@nixpkgs.nixlore.dev>
In-Reply-To: <287036@nixpkgs.nixlore.dev>
References: <287036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287036/commits/e63e9271bb7eebfe6159d544bec875ecd64c96ba
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/apache-kafka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
index ef54be5bb71a..e33eb4fdcc85 100644
--- a/pkgs/servers/apache-kafka/default.nix
+++ b/pkgs/servers/apache-kafka/default.nix
@@ -4,9 +4,9 @@
 let
   versionMap = {
     "3.5" = {
-      kafkaVersion = "3.5.0";
+      kafkaVersion = "3.5.2";
       scalaVersion = "2.13";
-      sha256 = "sha256-KjpGjgab5XDxbWEqgZbC96kge36shlvpNNIM4SUusvg=";
+      sha256 = "sha256-vBryxHFLPFB8qpFFkMKOeBX2Zxp0MkvEd+HIOohUg8M=";
       jre = jdk17_headless;
     };
     "3.4" = {
