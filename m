From: "Jon" <16549839+gnuion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Update pkgs/by-name/ch/chart-releaser/package.nix
Date: Tue, 21 May 2024 11:51:12 +0000
Message-ID: <313376.patch.5ea5b6fc3229@nixpkgs.nixlore.dev>
In-Reply-To: <313376@nixpkgs.nixlore.dev>
References: <313376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313376/commits/5ea5b6fc32296d0bf2e587233617f55ba3f2e3bf
X-GitHub-Login: gnuion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dawid Dziurla <dawidd0811@gmail.com>
---
 pkgs/by-name/ch/chart-releaser/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ch/chart-releaser/package.nix b/pkgs/by-name/ch/chart-releaser/package.nix
index 7d6e2b7ed552..4bacdccc5e03 100644
--- a/pkgs/by-name/ch/chart-releaser/package.nix
+++ b/pkgs/by-name/ch/chart-releaser/package.nix
@@ -23,7 +23,6 @@ buildGoModule rec {
 
   # Don't run tests.
   doCheck = false;
-  doInstallCheck = false;
 
   vendorHash = "sha256-S/V1kTgD/cXaJNYpPPNjM9ya2zv6Bsy/YBn7I/1EjwI=";
 
