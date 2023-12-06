From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c-ares: update source URL
Date: Wed, 06 Dec 2023 21:43:30 +0000
Message-ID: <272551.patch.9a86511f1216@nixpkgs.nixlore.dev>
In-Reply-To: <272551@nixpkgs.nixlore.dev>
References: <272551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272551/commits/9a86511f121609363c9f0e07f49e4a1b7d7fc98e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

c-ares has moved to the new URL in 2021[^1], and now old link only
redirects to the new one. Moreover, old link is broken on IPv6-only
networks (old domain resolves to IPv6 address, but this address refuses
connections). This commit changes link to the current one.

[^1]: https://lists.haxx.se/pipermail/c-ares/2021-September/000001.html

(cherry picked from commit 321e06827d7e78b041de86b27f9fe1dc0b786bbd)
---
 pkgs/development/libraries/c-ares/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/c-ares/default.nix b/pkgs/development/libraries/c-ares/default.nix
index b8201f8ce5c6..60578f79ea57 100644
--- a/pkgs/development/libraries/c-ares/default.nix
+++ b/pkgs/development/libraries/c-ares/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   version = "1.19.1";
 
   src = fetchurl {
-    url = "https://c-ares.haxx.se/download/${pname}-${version}.tar.gz";
+    url = "https://c-ares.org/download/${pname}-${version}.tar.gz";
     sha256 = "sha256-MhcAOZty7Q4DfQB0xinndB9rLsLdqSlWq+PpZx0+Jo4=";
   };
 
