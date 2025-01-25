From: "normalc" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ruffle: remove govanify from `meta.maintainers`
Date: Sat, 25 Jan 2025 22:09:12 +0000
Message-ID: <376808.patch.b845aa355f46@nixpkgs.nixlore.dev>
In-Reply-To: <376808@nixpkgs.nixlore.dev>
References: <376808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376808/commits/b845aa355f4653624621529347d6d167e71f0178
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruffle/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index a05fbf8cbb02..65524055c617 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -114,7 +114,6 @@ rustPlatform.buildRustPackage {
       lib.licenses.asl20
     ];
     maintainers = [
-      lib.maintainers.govanify
       lib.maintainers.jchw
       lib.maintainers.normalcea
     ];
