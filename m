From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] borgbackup: reenable fixed test
Date: Mon, 05 May 2025 23:18:55 +0000
Message-ID: <404515.patch.a4ac5e846c84@nixpkgs.nixlore.dev>
In-Reply-To: <404515@nixpkgs.nixlore.dev>
References: <404515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404515/commits/a4ac5e846c84507d5ce2f9397aa0a6a98f7399a0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reported upstream in 2023 and couldn't reproduce it anymore on 1.4.1.
---
 pkgs/by-name/bo/borgbackup/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/bo/borgbackup/package.nix b/pkgs/by-name/bo/borgbackup/package.nix
index 0a9823869efa..afcc6d71902d 100644
--- a/pkgs/by-name/bo/borgbackup/package.nix
+++ b/pkgs/by-name/bo/borgbackup/package.nix
@@ -121,8 +121,6 @@ python.pkgs.buildPythonApplication rec {
     "test_get_keys_dir"
     "test_get_security_dir"
     "test_get_config_dir"
-    # https://github.com/borgbackup/borg/issues/6573
-    "test_basic_functionality"
   ];
 
   preCheck = ''
