From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dotnetCorePackages.dotnet_9.vmr: 9.0.6 -> 9.0.7
Date: Fri, 11 Jul 2025 21:38:01 +0000
Message-ID: <424436.patch.10b94aefe1db@nixpkgs.nixlore.dev>
In-Reply-To: <424436@nixpkgs.nixlore.dev>
References: <424436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424436/commits/10b94aefe1db220a6bd926ff9f094f9de13e7c10
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f1decc9abe9fa3ae29d84e8b8ee84613220025ff)
---
 .../development/compilers/dotnet/9/release-info.json |  2 +-
 pkgs/development/compilers/dotnet/9/release.json     | 12 ++++++------
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/9/release-info.json b/pkgs/development/compilers/dotnet/9/release-info.json
index 0650ebbfee32..7ed8811d305a 100644
--- a/pkgs/development/compilers/dotnet/9/release-info.json
+++ b/pkgs/development/compilers/dotnet/9/release-info.json
@@ -1,5 +1,5 @@
 {
-  "tarballHash": "sha256-jyXUjn7AqUswtwLBkO54YJo0hSDuvvMsHmv6GW8p15Q=",
+  "tarballHash": "sha256-9oGCuV+kQe+2Oypxyj+YSYtmTo2BlkaQzk7E+FWYGkQ=",
   "artifactsUrl": "https://builds.dotnet.microsoft.com/source-built-artifacts/assets/Private.SourceBuilt.Artifacts.9.0.106-servicing.25230.1.centos.9-x64.tar.gz",
   "artifactsHash": "sha256-z45Rk63ad5VL5pslOUktewJQOHYLQlOgz/ZiT9v/UNo="
 }
diff --git a/pkgs/development/compilers/dotnet/9/release.json b/pkgs/development/compilers/dotnet/9/release.json
index e9e6003512b9..13305a8e6a09 100644
--- a/pkgs/development/compilers/dotnet/9/release.json
+++ b/pkgs/development/compilers/dotnet/9/release.json
@@ -1,10 +1,10 @@
 {
-  "release": "9.0.6",
+  "release": "9.0.7",
   "channel": "9.0",
-  "tag": "v9.0.6",
-  "sdkVersion": "9.0.107",
-  "runtimeVersion": "9.0.6",
-  "aspNetCoreVersion": "9.0.6",
+  "tag": "v9.0.7",
+  "sdkVersion": "9.0.108",
+  "runtimeVersion": "9.0.7",
+  "aspNetCoreVersion": "9.0.7",
   "sourceRepository": "https://github.com/dotnet/dotnet",
-  "sourceVersion": "3b2a975be6836979a19db7625a972b46a36efaeb"
+  "sourceVersion": "2d8506e0fc69ec3d8e92eb3090e18fdb5f8636f5"
 }
