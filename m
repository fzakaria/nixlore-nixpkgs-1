From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtorrent: 0.9.8-unstable-2024-08-09 -> 0.9.8-unstable-2024-08-20
Date: Sat, 24 Aug 2024 09:57:14 +0000
Message-ID: <336987.patch.525f35f16ef3@nixpkgs.nixlore.dev>
In-Reply-To: <336987@nixpkgs.nixlore.dev>
References: <336987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336987/commits/525f35f16ef38c1999ae078c1b18492925e12bc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtorrent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rt/rtorrent/package.nix b/pkgs/by-name/rt/rtorrent/package.nix
index 4f99e5852f88..59b346116147 100644
--- a/pkgs/by-name/rt/rtorrent/package.nix
+++ b/pkgs/by-name/rt/rtorrent/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation {
   pname = "rakshasa-rtorrent";
-  version = "0.9.8-unstable-2024-08-09";
+  version = "0.9.8-unstable-2024-08-20";
 
   src = fetchFromGitHub {
     owner = "rakshasa";
     repo = "rtorrent";
-    rev = "892e595015404c125df4a836b2a4fa18c01b4586";
-    hash = "sha256-y7VlpviWT4kq4sfeWq00qM40tBAyGFBAplwrji45dOc=";
+    rev = "eacf9798e2787df7dd4d5c800a46bac7931ac41c";
+    hash = "sha256-VJ2QJfBRUgk0KcCZTHtlyBIMVhs0UfYWAPlTeA98VZU=";
   };
 
   outputs = [ "out" "man" ];
