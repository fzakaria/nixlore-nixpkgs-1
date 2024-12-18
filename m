From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yams: disable auto update
Date: Wed, 18 Dec 2024 10:58:05 +0000
Message-ID: <366119.patch.bf2ef3625891@nixpkgs.nixlore.dev>
In-Reply-To: <366119@nixpkgs.nixlore.dev>
References: <366119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366119/commits/bf2ef36258910ed8a52f349144d346527bbeb4db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yams/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ya/yams/package.nix b/pkgs/by-name/ya/yams/package.nix
index 713d8a96b762..99a964ed6bf4 100644
--- a/pkgs/by-name/ya/yams/package.nix
+++ b/pkgs/by-name/ya/yams/package.nix
@@ -6,6 +6,7 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "yams";
+  # nixpkgs-update: no auto update
   version = "0.7.3";
 
   src = fetchFromGitHub {
