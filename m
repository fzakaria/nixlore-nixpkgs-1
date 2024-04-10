From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yarn-berry: fix name
Date: Wed, 10 Apr 2024 10:21:37 +0000
Message-ID: <303076.patch.227f0a708e3f@nixpkgs.nixlore.dev>
In-Reply-To: <303076@nixpkgs.nixlore.dev>
References: <303076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303076/commits/227f0a708e3f8e78895813c6f2bd5ff17b7d5a2c
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yarn-berry/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/yarn-berry/default.nix b/pkgs/development/tools/yarn-berry/default.nix
index b1f0788dacda..3fc8cba2fedb 100644
--- a/pkgs/development/tools/yarn-berry/default.nix
+++ b/pkgs/development/tools/yarn-berry/default.nix
@@ -1,7 +1,7 @@
 { fetchFromGitHub, lib, nodejs, stdenv, yarn }:
 
 stdenv.mkDerivation rec {
-  name = "yarn-berry";
+  pname = "yarn-berry";
   version = "4.1.1";
 
   src = fetchFromGitHub {
