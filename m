From: "Sebastian Rieger" <sebastian.rieger@informatik.hs-fulda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] containerlab: fix nix file format
Date: Sun, 04 May 2025 10:45:08 +0000
Message-ID: <404091.patch.870855abfffd@nixpkgs.nixlore.dev>
In-Reply-To: <404091@nixpkgs.nixlore.dev>
References: <404091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404091/commits/870855abfffd0fbaf4fcefdbe338d62775006bcb
X-GitHub-Login: srieger1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/containerlab/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/containerlab/package.nix b/pkgs/by-name/co/containerlab/package.nix
index d58db901cd19..ab1f24407686 100644
--- a/pkgs/by-name/co/containerlab/package.nix
+++ b/pkgs/by-name/co/containerlab/package.nix
@@ -3,7 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
-  versionCheckHook
+  versionCheckHook,
 }:
 
 buildGoModule rec {
