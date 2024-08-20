From: "RoyDubnium" <72664566+RoyDubnium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdiskinfo: change pname to lowercase
Date: Tue, 20 Aug 2024 12:05:19 +0000
Message-ID: <336050.patch.ec1d36d34100@nixpkgs.nixlore.dev>
In-Reply-To: <336050@nixpkgs.nixlore.dev>
References: <336050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336050/commits/ec1d36d34100f8c9ee99442ad4311a16f2499cb3
X-GitHub-Login: RoyDubnium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdiskinfo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qd/qdiskinfo/package.nix b/pkgs/by-name/qd/qdiskinfo/package.nix
index 41ad61351127..5105e6c30a1c 100644
--- a/pkgs/by-name/qd/qdiskinfo/package.nix
+++ b/pkgs/by-name/qd/qdiskinfo/package.nix
@@ -8,7 +8,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "QDiskInfo";
+  pname = "qdiskinfo";
   version = "0.3";
 
   src = fetchFromGitHub {
