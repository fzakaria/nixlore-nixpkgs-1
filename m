From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libtiff: clarify the need for rename-version.patch
Date: Wed, 18 Oct 2023 10:01:45 +0000
Message-ID: <261791.patch.bfa7372576dd@nixpkgs.nixlore.dev>
In-Reply-To: <261791@nixpkgs.nixlore.dev>
References: <261791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261791/commits/bfa7372576dda9e851ef0d2b4b6ce2167be7a65e
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libtiff/rename-version.patch | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libtiff/rename-version.patch b/pkgs/development/libraries/libtiff/rename-version.patch
index ddd33ad49045..3e93569d4245 100644
--- a/pkgs/development/libraries/libtiff/rename-version.patch
+++ b/pkgs/development/libraries/libtiff/rename-version.patch
@@ -1,3 +1,4 @@
+fix case-insensitive build
 --- a/Makefile.am
 +++ b/Makefile.am
 @@ -34,7 +34,7 @@ docfiles = \
