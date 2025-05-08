From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] .editorconfig: fix moved folders
Date: Thu, 08 May 2025 07:10:38 +0000
Message-ID: <405145.patch.006ebaaff9d7@nixpkgs.nixlore.dev>
In-Reply-To: <405145@nixpkgs.nixlore.dev>
References: <405145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405145/commits/006ebaaff9d72b7fcbe5990a6b0f74c0e91f8699
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0245105e541d86179775f8d5d07bb144dfda435a)
---
 .editorconfig | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/.editorconfig b/.editorconfig
index 9985162dbb32..4da4be2c075a 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -84,7 +84,7 @@ trim_trailing_whitespace = unset
 [nixos/modules/services/networking/ircd-hybrid/*.{conf,in}]
 trim_trailing_whitespace = unset
 
-[pkgs/build-support/dotnetenv/Wrapper/**]
+[pkgs/build-support/dotnet/dotnetenv/Wrapper/**]
 end_of_line = unset
 indent_style = unset
 insert_final_newline = unset
@@ -112,7 +112,7 @@ end_of_line = unset
 insert_final_newline = unset
 trim_trailing_whitespace = unset
 
-[pkgs/tools/virtualization/ovftool/*.ova]
+[pkgs/by-name/ov/ovftool/*.ova]
 end_of_line = unset
 insert_final_newline = unset
 trim_trailing_whitespace = unset
