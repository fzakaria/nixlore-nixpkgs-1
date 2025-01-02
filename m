From: "Sergei Yelin" <elinsn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] livebook: v0.14.4 -> v0.14.5
Date: Thu, 02 Jan 2025 18:22:53 +0000
Message-ID: <370326.patch.781c3affaf34@nixpkgs.nixlore.dev>
In-Reply-To: <370326@nixpkgs.nixlore.dev>
References: <370326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370326/commits/781c3affaf3476eff654c3590399fbe22dde4014
X-GitHub-Login: kpy3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livebook/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/livebook/package.nix b/pkgs/by-name/li/livebook/package.nix
index c346aa664be0..eb9bb0fcc5a2 100644
--- a/pkgs/by-name/li/livebook/package.nix
+++ b/pkgs/by-name/li/livebook/package.nix
@@ -10,7 +10,7 @@
 }:
 beamPackages.mixRelease rec {
   pname = "livebook";
-  version = "0.14.4";
+  version = "0.14.5";
 
   inherit elixir;
 
@@ -22,7 +22,7 @@ beamPackages.mixRelease rec {
     owner = "livebook-dev";
     repo = "livebook";
     rev = "v${version}";
-    hash = "sha256-XpBJlPLr7E3OqTnLxnSmKCgDyiU1hT8WfOhWeRGYROA=";
+    hash = "sha256-VSxW+X5zt6npV4tVVgTEvQhjA+jTramSX5h92BWWaQM=";
   };
 
   mixFodDeps = beamPackages.fetchMixDeps {
