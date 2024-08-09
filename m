From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretalx: 2024.2.0 -> 2024.2.1
Date: Fri, 09 Aug 2024 11:46:36 +0000
Message-ID: <333427.patch.69421c7717a3@nixpkgs.nixlore.dev>
In-Reply-To: <333427@nixpkgs.nixlore.dev>
References: <333427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333427/commits/69421c7717a3083a07d357be7df40047e95b2bed
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pretalx/pretalx/compare/v2024.2.0...v2024.2.1

Changelog: https://docs.pretalx.org/en/latest/changelog.html
---
 pkgs/by-name/pr/pretalx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index b60c5ee7244a..94fb2357465b 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -29,13 +29,13 @@ let
     };
   };
 
-  version = "2024.2.0";
+  version = "2024.2.1";
 
   src = fetchFromGitHub {
     owner = "pretalx";
     repo = "pretalx";
     rev = "v${version}";
-    hash = "sha256-2HkxFS+T/lN/8EvAL3S4iVYn30y0OPmaUSneEPEA62k=";
+    hash = "sha256-D0ju9aOVy/new9GWqyFalZYCisdmM7irWSbn2TVCJYQ=";
   };
 
   meta = with lib; {
