From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv/darwin: add `darwin.{libutil,copyfile}` to SDK packages
Date: Thu, 07 Nov 2024 19:10:53 +0000
Message-ID: <354296.patch.38835c825661@nixpkgs.nixlore.dev>
In-Reply-To: <354296@nixpkgs.nixlore.dev>
References: <354296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354296/commits/38835c82566164a08de5b95531a65ca4a261ec1b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 6f8ffaec92f1..cce15dff2b7b 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -349,9 +349,11 @@ let
     inherit (prevStage.darwin)
       Csu
       adv_cmds
+      copyfile
       libiconv
       libresolv
       libsbuf
+      libutil
       system_cmds
       ;
   };
