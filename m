From: "tobim" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] azure-sdk-for-cpp: keep the copyright in "out"
Date: Sun, 13 Oct 2024 07:05:38 +0000
Message-ID: <348202.patch.aa0e78b658db@nixpkgs.nixlore.dev>
In-Reply-To: <348202@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202/commits/aa0e78b658db47ec37d9d1754974ef7d92f074ec
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yueh-Shun Li <shamrocklee@posteo.net>
---
 pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix     | 3 ++-
 .../libraries/azure-sdk-for-cpp/core-tracing-opentelemetry.nix | 3 ++-
 pkgs/development/libraries/azure-sdk-for-cpp/core.nix          | 3 ++-
 pkgs/development/libraries/azure-sdk-for-cpp/data-tables.nix   | 3 ++-
 pkgs/development/libraries/azure-sdk-for-cpp/identity.nix      | 3 ++-
 .../messaging-eventhubs-checkpointstore-blob.nix               | 3 ++-
 .../libraries/azure-sdk-for-cpp/messaging-eventhubs.nix        | 3 ++-
 .../libraries/azure-sdk-for-cpp/security-attestation.nix       | 3 ++-
 .../azure-sdk-for-cpp/security-keyvault-administration.nix     | 3 ++-
 .../azure-sdk-for-cpp/security-keyvault-certificates.nix       | 3 ++-
 .../libraries/azure-sdk-for-cpp/security-keyvault-keys.nix     | 3 ++-
 .../libraries/azure-sdk-for-cpp/security-keyvault-secrets.nix  | 3 ++-
 pkgs/development/libraries/azure-sdk-for-cpp/storage-blobs.nix | 3 ++-
 .../development/libraries/azure-sdk-for-cpp/storage-common.nix | 3 ++-
 .../libraries/azure-sdk-for-cpp/storage-files-datalake.nix     | 3 ++-
 .../libraries/azure-sdk-for-cpp/storage-files-shares.nix       | 3 ++-
 .../development/libraries/azure-sdk-for-cpp/storage-queues.nix | 3 ++-
 17 files changed, 34 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix b/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix
index cd49944c4d70..37692811b8da 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix
@@ -56,7 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    moveToOutput "share" $dev
+    moveToOutput "share" "$dev"
+    moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
   doCheck = false;
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/core-tracing-opentelemetry.nix b/pkgs/development/libraries/azure-sdk-for-cpp/core-tracing-opentelemetry.nix
index 2f31acf60dd5..b17f7db6cda0 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/core-tracing-opentelemetry.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/core-tracing-opentelemetry.nix
@@ -48,7 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    moveToOutput "share" $dev
+    moveToOutput "share" "$dev"
+    moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
   doCheck = false;
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/core.nix b/pkgs/development/libraries/azure-sdk-for-cpp/core.nix
index 3a58e80ef9c2..3520617d5374 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/core.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/core.nix
@@ -51,7 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    moveToOutput "share" $dev
+    moveToOutput "share" "$dev"
+    moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
   passthru.updateScript = nix-update-script {
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/data-tables.nix b/pkgs/development/libraries/azure-sdk-for-cpp/data-tables.nix
index b4dee1203bec..61f92bce0c64 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/data-tables.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/data-tables.nix
@@ -52,7 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    moveToOutput "share" $dev
+    moveToOutput "share" "$dev"
+    moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
   doCheck = false;
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/identity.nix b/pkgs/development/libraries/azure-sdk-for-cpp/identity.nix
index dac966e8be77..d8e174d6b0ac 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/identity.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/identity.nix
@@ -48,7 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    moveToOutput "share" $dev
+    moveToOutput "share" "$dev"
+    moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
   doCheck = false;
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs-checkpointstore-blob.nix b/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs-checkpointstore-blob.nix
index dbd634e027be..e32d9124973e 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs-checkpointstore-blob.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs-checkpointstore-blob.nix
@@ -52,7 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    moveToOutput "share" $dev
+    moveToOutput "share" "$dev"
+    moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
   doCheck = false;
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs.nix b/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs.nix
index 8bc86299931e..f6de6c9091bf 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/messaging-eventhubs.nix
@@ -51,7 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    moveToOutput "share" $dev
+    moveToOutput "share" "$dev"
+    moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
   doCheck = false;
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/security-attestation.nix b/pkgs/development/libraries/azure-sdk-for-cpp/security-attestation.nix
index 8ac9523789c1..82b6b7a3052a 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/security-attestation.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/security-attestation.nix
@@ -50,7 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    moveToOutput "share" $dev
+    moveToOutput "share" "$dev"
+    moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
   passthru.updateScript = nix-update-script {
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-administration.nix b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-administration.nix
index 12b0776d8bdb..6d05cf2e3bc7 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-administration.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-administration.nix
@@ -46,7 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    moveToOutput "share" $dev
+    moveToOutput "share" "$dev"
+    moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
   doCheck = false;
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-certificates.nix b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-certificates.nix
index 3f4b5c460b3c..35cf2d75b480 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-certificates.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-certificates.nix
@@ -46,7 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    moveToOutput "share" $dev
+    moveToOutput "share" "$dev"
+    moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
   doCheck = false;
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-keys.nix b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-keys.nix
index 0f160c16b790..68d304c843cd 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-keys.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-keys.nix
@@ -46,7 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    moveToOutput "share" $dev
+    moveToOutput "share" "$dev"
+    moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
   doCheck = false;
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-secrets.nix b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-secrets.nix
index 68bc7ce42dec..f91b0cb8516c 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-secrets.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/security-keyvault-secrets.nix
@@ -46,7 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    moveToOutput "share" $dev
+    moveToOutput "share" "$dev"
+    moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
   doCheck = false;
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/storage-blobs.nix b/pkgs/development/libraries/azure-sdk-for-cpp/storage-blobs.nix
index 03569d61b803..402c75ae8245 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/storage-blobs.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/storage-blobs.nix
@@ -46,7 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    moveToOutput "share" $dev
+    moveToOutput "share" "$dev"
+    moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
   doCheck = false;
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/storage-common.nix b/pkgs/development/libraries/azure-sdk-for-cpp/storage-common.nix
index c85aef042c0e..3003056995dc 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/storage-common.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/storage-common.nix
@@ -52,7 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    moveToOutput "share" $dev
+    moveToOutput "share" "$dev"
+    moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
   doCheck = false;
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-datalake.nix b/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-datalake.nix
index 6972c93a123f..68e840661e1f 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-datalake.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-datalake.nix
@@ -50,7 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    moveToOutput "share" $dev
+    moveToOutput "share" "$dev"
+    moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
   doCheck = false;
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-shares.nix b/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-shares.nix
index c7a64f3c5865..50dad78c3d25 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-shares.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/storage-files-shares.nix
@@ -46,7 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    moveToOutput "share" $dev
+    moveToOutput "share" "$dev"
+    moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
   doCheck = false;
diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/storage-queues.nix b/pkgs/development/libraries/azure-sdk-for-cpp/storage-queues.nix
index f34d9144b1c3..cd3d1f114384 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/storage-queues.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/storage-queues.nix
@@ -46,7 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    moveToOutput "share" $dev
+    moveToOutput "share" "$dev"
+    moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
   '';
 
   doCheck = false;
