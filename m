From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbox: 4.7.6 -> 4.7.7
Date: Fri, 11 Dec 2026 23:37:32 +0000
Message-ID: <601087.patch.e6a1283f0770@nixpkgs.nixlore.dev>
In-Reply-To: <601087@nixpkgs.nixlore.dev>
References: <601087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601087/commits/e6a1283f0770636c0f89f9a35cfd5e2e8c8a0fd2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211233732.zsz2LU4cvMtIzFALwHLQS6Fcuk6hZHh0Sz9AEwyXFRw@z>

---
 pkgs/by-name/ne/netbox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/package.nix b/pkgs/by-name/ne/netbox/package.nix
index 45b0a7015128..5a22dfa04897 100644
--- a/pkgs/by-name/ne/netbox/package.nix
+++ b/pkgs/by-name/ne/netbox/package.nix
@@ -19,14 +19,14 @@ let
 in
 py.pkgs.buildPythonApplication (finalAttrs: {
   pname = "netbox";
-  version = "4.7.6";
+  version = "4.7.7";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "netbox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xF+msh9hiHNw0wgWd523nJrUbUZSdfn/4HfJFhpwe+M=";
+    hash = "sha256-Kofip6oIqDonaDRQeM12fnkGfQrYcqw07Gl2MuuPsSU=";
   };
 
   patches = [
