From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] go-task: enable doCheck
Date: Sat, 18 Jan 2025 18:16:15 +0000
Message-ID: <374858.patch.bda8571c1695@nixpkgs.nixlore.dev>
In-Reply-To: <374858@nixpkgs.nixlore.dev>
References: <374858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374858/commits/bda8571c1695ceef06c27e924793c328472c020d
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-task/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/go/go-task/package.nix b/pkgs/by-name/go/go-task/package.nix
index e4d07822e385..fe1d1bf60921 100644
--- a/pkgs/by-name/go/go-task/package.nix
+++ b/pkgs/by-name/go/go-task/package.nix
@@ -21,8 +21,6 @@ buildGoModule rec {
 
   vendorHash = "sha256-DR9G+I6PYk8jrR0CZiPqtuULTMekATNSLjyHACOmlbk=";
 
-  doCheck = false;
-
   nativeBuildInputs = [ installShellFiles ];
 
   subPackages = [ "cmd/task" ];
