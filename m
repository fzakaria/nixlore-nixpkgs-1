From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graylog-6_0: 6.0.4 -> 6.0.8
Date: Sun, 24 Nov 2024 15:12:11 +0000
Message-ID: <358733.patch.f077b3d5e677@nixpkgs.nixlore.dev>
In-Reply-To: <358733@nixpkgs.nixlore.dev>
References: <358733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358733/commits/f077b3d5e677d1b086901317ed2cd5f91223c19b
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changlog can be found here:
https://go2docs.graylog.org/6-0/changelogs/changelog.html#Graylog608
---
 pkgs/tools/misc/graylog/6.0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/graylog/6.0.nix b/pkgs/tools/misc/graylog/6.0.nix
index eab48ab27be8..6ce8484b4d06 100644
--- a/pkgs/tools/misc/graylog/6.0.nix
+++ b/pkgs/tools/misc/graylog/6.0.nix
@@ -2,8 +2,8 @@
 let
   buildGraylog = callPackage ./graylog.nix {};
 in buildGraylog {
-  version = "6.0.4";
-  hash = "sha256-PU7AepIRwx7FibBkZaQUWUy3v2MeM7cS77FH28aj8I8=";
+  version = "6.0.8";
+  hash = "sha256-j+TkXoogRd24oo0grzDGGEOyQlf2+cMxY3nKCWamS6c=";
   maintainers = with lib.maintainers; [ bbenno ];
   license = lib.licenses.sspl;
 }
