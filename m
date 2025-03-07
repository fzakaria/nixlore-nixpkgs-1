From: "bstanderline" <153822813+bstanderline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] graylog-6_0: 6.0.8 -> 6.0.12
Date: Fri, 07 Mar 2025 17:08:58 +0000
Message-ID: <387964.patch.9286d9a1c469@nixpkgs.nixlore.dev>
In-Reply-To: <387964@nixpkgs.nixlore.dev>
References: <387964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387964/commits/9286d9a1c4698d9fd8629a2934ca56292844176b
X-GitHub-Login: bstanderline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/graylog/6.0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/graylog/6.0.nix b/pkgs/tools/misc/graylog/6.0.nix
index 6ce8484b4d06..7b24b2e98772 100644
--- a/pkgs/tools/misc/graylog/6.0.nix
+++ b/pkgs/tools/misc/graylog/6.0.nix
@@ -2,8 +2,8 @@
 let
   buildGraylog = callPackage ./graylog.nix {};
 in buildGraylog {
-  version = "6.0.8";
-  hash = "sha256-j+TkXoogRd24oo0grzDGGEOyQlf2+cMxY3nKCWamS6c=";
+  version = "6.0.12";
+  hash = "sha256-O1seFUGg83L5XE1TcOVJe18gKq26b3nDPLGjNqr2VUc=";
   maintainers = with lib.maintainers; [ bbenno ];
   license = lib.licenses.sspl;
 }
