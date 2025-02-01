From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermost: add goModules attribute for update script
Date: Sat, 01 Feb 2025 22:05:58 +0000
Message-ID: <378667.patch.0b0e3a872fa0@nixpkgs.nixlore.dev>
In-Reply-To: <378667@nixpkgs.nixlore.dev>
References: <378667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378667/commits/0b0e3a872fa005b9f4b998a10c26f7b6f11f5b61
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mattermost/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
index 534fa7759184..03763b6f3f16 100644
--- a/pkgs/by-name/ma/mattermost/package.nix
+++ b/pkgs/by-name/ma/mattermost/package.nix
@@ -49,6 +49,7 @@ let
             pname
             version
             src
+            goModules
             npmDeps
             webapp
             meta
