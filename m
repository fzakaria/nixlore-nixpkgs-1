From: "Dimakow" <dimakow@nextstack.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bump authelia to v4.38.9
Date: Wed, 10 Jul 2024 20:19:56 +0000
Message-ID: <326177.patch.12405ca9885b@nixpkgs.nixlore.dev>
In-Reply-To: <326177@nixpkgs.nixlore.dev>
References: <326177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326177/commits/12405ca9885b0b40c68715d1ff2da649da2c2742
X-GitHub-Login: dimakow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/authelia/sources.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/authelia/sources.nix b/pkgs/servers/authelia/sources.nix
index 3405a035fe56..9483d8347483 100644
--- a/pkgs/servers/authelia/sources.nix
+++ b/pkgs/servers/authelia/sources.nix
@@ -1,7 +1,7 @@
 { fetchFromGitHub }:
 rec {
   pname = "authelia";
-  version = "4.37.5";
+  version = "4.38.9";
 
   src = fetchFromGitHub {
     owner = "authelia";
