From: =?utf-8?q?Simon_=C5=BDlender?= <pub.git@zlender.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] redoc-cli: mark broken
Date: Fri, 08 Dec 2023 13:12:59 +0000
Message-ID: <272904.patch.4a52995a3a5c@nixpkgs.nixlore.dev>
In-Reply-To: <272904@nixpkgs.nixlore.dev>
References: <272904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272904/commits/4a52995a3a5c14c0e9c553b340c9db93c3489639
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 23a007dd2b0919644a802c5cbe67392e3c554f4a)
---
 pkgs/development/tools/redoc-cli/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/redoc-cli/default.nix b/pkgs/development/tools/redoc-cli/default.nix
index ed475e08fa44..de30e43d5eaf 100644
--- a/pkgs/development/tools/redoc-cli/default.nix
+++ b/pkgs/development/tools/redoc-cli/default.nix
@@ -30,5 +30,7 @@ buildNpmPackage rec {
     license = lib.licenses.mit;
     mainProgram = "redoc-cli";
     maintainers = with lib.maintainers; [ veehaitch ];
+    # https://github.com/NixOS/nixpkgs/issues/272217
+    broken = true;
   };
 }
