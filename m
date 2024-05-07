From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmbim: remove unused systemd input
Date: Tue, 07 May 2024 18:08:35 +0000
Message-ID: <309905.patch.8ea6b8dcacec@nixpkgs.nixlore.dev>
In-Reply-To: <309905@nixpkgs.nixlore.dev>
References: <309905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309905/commits/8ea6b8dcacecd3b6565978c552c8148f8ce19d77
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops.

Fixes: 234502f34803 ("libmbim: remove unused systemd dependency")
---
 pkgs/development/libraries/libmbim/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/libmbim/default.nix b/pkgs/development/libraries/libmbim/default.nix
index dfb1c93bb6fb..ee4acc094e66 100644
--- a/pkgs/development/libraries/libmbim/default.nix
+++ b/pkgs/development/libraries/libmbim/default.nix
@@ -7,7 +7,6 @@
 , glib
 , python3
 , help2man
-, systemd
 , bash-completion
 , bash
 , buildPackages
