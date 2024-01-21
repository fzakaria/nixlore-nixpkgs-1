From: "Manu [tennox]" <tennox+git@txlab.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init: docker-systemctl-replacement at 1.5.7417
Date: Sun, 21 Jan 2024 21:51:44 +0000
Message-ID: <282702.patch.585da2b37efe@nixpkgs.nixlore.dev>
In-Reply-To: <282702@nixpkgs.nixlore.dev>
References: <282702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282702/commits/585da2b37efe8cc3a73d1c04f1b4793a097d9225
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6375fac04d61..1235c3429d30 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3310,6 +3310,8 @@ self: super: with self; {
 
   docker = callPackage ../development/python-modules/docker { };
 
+  docker-systemctl-replacement = callPackage ../development/python-modules/docker-systemctl-replacement { };
+
   dockerfile-parse = callPackage ../development/python-modules/dockerfile-parse { };
 
   dockerpty = callPackage ../development/python-modules/dockerpty { };
