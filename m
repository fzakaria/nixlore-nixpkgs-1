From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] alice-lg: enable structuredAttrs
Date: Sat, 12 Dec 2026 11:34:53 +0000
Message-ID: <601269.patch.efc7f72248f5@nixpkgs.nixlore.dev>
In-Reply-To: <601269@nixpkgs.nixlore.dev>
References: <601269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601269/commits/efc7f72248f59d4da7c752f5ec2f1357a6fd5f6e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alice-lg/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/al/alice-lg/package.nix b/pkgs/by-name/al/alice-lg/package.nix
index cd9cee4c946e..6d7a739dc79a 100644
--- a/pkgs/by-name/al/alice-lg/package.nix
+++ b/pkgs/by-name/al/alice-lg/package.nix
@@ -23,6 +23,7 @@ buildGoModule (finalAttrs: {
   };
 
   vendorHash = "sha256-OkOUgW6BHJKIdY1soMqTXhL6RYy3567iL1/VZasIdvQ=";
+  __structuredAttrs = true;
 
   passthru.ui = stdenv.mkDerivation {
     pname = "alice-lg-ui";
