From: "Marin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] remove pkgs
Date: Wed, 07 May 2025 15:52:33 +0000
Message-ID: <404962.patch.e3d17c100454@nixpkgs.nixlore.dev>
In-Reply-To: <404962@nixpkgs.nixlore.dev>
References: <404962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404962/commits/e3d17c1004542b4c940a4f29b6773f7801c88983
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fugi <me@fugi.dev>
---
 pkgs/by-name/li/linkding/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
index 3b0ae7e43892..0b3c14289695 100644
--- a/pkgs/by-name/li/linkding/package.nix
+++ b/pkgs/by-name/li/linkding/package.nix
@@ -6,7 +6,6 @@
   nixosTests,
   nodejs,
   npmHooks,
-  pkgs,
   playwright-driver,
   python3Packages,
   uwsgi,
