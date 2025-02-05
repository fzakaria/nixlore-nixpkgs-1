From: "Jeff Labonte" <grimsleepless@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Update package.nix
Date: Wed, 05 Feb 2025 01:17:41 +0000
Message-ID: <379457.patch.482a246751f3@nixpkgs.nixlore.dev>
In-Reply-To: <379457@nixpkgs.nixlore.dev>
References: <379457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379457/commits/482a246751f34c106efe785bb8e0f4fa02d983d5
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailspring/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mailspring/package.nix b/pkgs/by-name/ma/mailspring/package.nix
index 389ee42d77f7..5d6da9872ff7 100644
--- a/pkgs/by-name/ma/mailspring/package.nix
+++ b/pkgs/by-name/ma/mailspring/package.nix
@@ -5,7 +5,7 @@
 }:
 let
   pname = "mailspring";
-  version = "1.14.0";
+  version = "1.15.1-cb02bf10";
 
   meta = {
     description = "Beautiful, fast and maintained fork of Nylas Mail by one of the original authors";
