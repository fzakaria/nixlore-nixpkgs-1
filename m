From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-rss-plugin-feediron: 1.32 -> 1.33
Date: Mon, 24 Feb 2025 16:22:54 +0000
Message-ID: <384802.patch.2258a5dbd2b2@nixpkgs.nixlore.dev>
In-Reply-To: <384802@nixpkgs.nixlore.dev>
References: <384802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384802/commits/2258a5dbd2b2a792dd33cfebb0349477d86a1614
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-rss-plugin-feediron/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tt/tt-rss-plugin-feediron/package.nix b/pkgs/by-name/tt/tt-rss-plugin-feediron/package.nix
index fa2bb41a323b..8e92d249f6f4 100644
--- a/pkgs/by-name/tt/tt-rss-plugin-feediron/package.nix
+++ b/pkgs/by-name/tt/tt-rss-plugin-feediron/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "tt-rss-plugin-feediron";
-  version = "1.32";
+  version = "1.33";
 
   src = fetchFromGitHub {
     owner = "feediron";
     repo = "ttrss_plugin-feediron";
     rev = "v${version}";
-    sha256 = "0a4nq0k0zmgmx7dzz70smhp0yxp7jynk9djz0nnbaa138h8888pr";
+    sha256 = "sha256-KU4XQJNK7Ua7rZaXA32lv16RlloCysAb54E5kEY847A=";
   };
 
   installPhase = ''
