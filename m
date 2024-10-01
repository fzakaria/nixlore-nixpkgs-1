From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] slskd: add meta.mainProgram
Date: Tue, 01 Oct 2024 21:57:13 +0000
Message-ID: <345785.patch.0b7c4c8d0d55@nixpkgs.nixlore.dev>
In-Reply-To: <345785@nixpkgs.nixlore.dev>
References: <345785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345785/commits/0b7c4c8d0d557a0f6cb788960cfb85dcc75821df
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8acd29403227d63ac3b3009d4fb5d46dbe0beb5d)
---
 pkgs/by-name/sl/slskd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sl/slskd/package.nix b/pkgs/by-name/sl/slskd/package.nix
index 713ca58ef7a5..3e3148fc656e 100644
--- a/pkgs/by-name/sl/slskd/package.nix
+++ b/pkgs/by-name/sl/slskd/package.nix
@@ -69,6 +69,7 @@ buildDotnetModule rec {
       ppom
       melvyn2
     ];
+    mainProgram = "slskd";
     platforms = lib.platforms.linux;
   };
 }
