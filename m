From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] .editorconfig: fix moved folders
Date: Wed, 07 May 2025 17:00:16 +0000
Message-ID: <404980.patch.0245105e541d@nixpkgs.nixlore.dev>
In-Reply-To: <404980@nixpkgs.nixlore.dev>
References: <404980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404980/commits/0245105e541d86179775f8d5d07bb144dfda435a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .editorconfig | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/.editorconfig b/.editorconfig
index 8b76069e8ad9..395bb435bf66 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -88,7 +88,7 @@ trim_trailing_whitespace = unset
 [nixos/modules/services/networking/ircd-hybrid/*.{conf,in}]
 trim_trailing_whitespace = unset
 
-[pkgs/build-support/dotnetenv/Wrapper/**]
+[pkgs/build-support/dotnet/dotnetenv/Wrapper/**]
 end_of_line = unset
 indent_style = unset
 insert_final_newline = unset
@@ -116,7 +116,7 @@ end_of_line = unset
 insert_final_newline = unset
 trim_trailing_whitespace = unset
 
-[pkgs/tools/virtualization/ovftool/*.ova]
+[pkgs/by-name/ov/ovftool/*.ova]
 end_of_line = unset
 insert_final_newline = unset
 trim_trailing_whitespace = unset
