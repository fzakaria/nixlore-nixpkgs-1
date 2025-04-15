From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liburcu: 0.15.1 -> 0.15.2
Date: Tue, 15 Apr 2025 05:31:30 +0000
Message-ID: <398767.patch.1913ffa3b850@nixpkgs.nixlore.dev>
In-Reply-To: <398767@nixpkgs.nixlore.dev>
References: <398767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398767/commits/1913ffa3b850eda69324af7d4ddb8fa6dac8ea82
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://raw.githubusercontent.com/urcu/userspace-rcu/v0.15.2/ChangeLog
---
 pkgs/by-name/li/liburcu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liburcu/package.nix b/pkgs/by-name/li/liburcu/package.nix
index c3e78a6fbb1a..ad7a5d83ce24 100644
--- a/pkgs/by-name/li/liburcu/package.nix
+++ b/pkgs/by-name/li/liburcu/package.nix
@@ -6,12 +6,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "0.15.1";
+  version = "0.15.2";
   pname = "liburcu";
 
   src = fetchurl {
     url = "https://lttng.org/files/urcu/userspace-rcu-${version}.tar.bz2";
-    hash = "sha256-mNZswS8sWIGHm5dvDFXRDTEUAVE74lTjvSjPOBH7UMg=";
+    hash = "sha256-WfNvK4vaG3Ygp+ztJjTybFSURIGKgxMCWjuwnAdmph0=";
   };
 
   outputs = [
