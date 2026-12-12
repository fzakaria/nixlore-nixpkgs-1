From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] cunicu: enable structuredAttrs
Date: Sat, 12 Dec 2026 11:34:55 +0000
Message-ID: <601269.patch.181e6e27f411@nixpkgs.nixlore.dev>
In-Reply-To: <601269@nixpkgs.nixlore.dev>
References: <601269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601269/commits/181e6e27f41199f99a0ea5675ba8c91e51c4a1cd
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cunicu/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cu/cunicu/package.nix b/pkgs/by-name/cu/cunicu/package.nix
index cd3f20db1a83..4c0da96f1884 100644
--- a/pkgs/by-name/cu/cunicu/package.nix
+++ b/pkgs/by-name/cu/cunicu/package.nix
@@ -22,6 +22,7 @@ buildGoModule (finalAttrs: {
   };
 
   vendorHash = "sha256-yFpkYI6ue5LXwRCj4EqWDBaO3TYzZ3Ov/39PRQWMWzk=";
+  __structuredAttrs = true;
 
   nativeBuildInputs = [
     installShellFiles
