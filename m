From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] homepage-dashboard: remove unused git argument from derivation
Date: Mon, 06 Jan 2025 17:23:49 +0000
Message-ID: <371505.patch.df15ebc8d9aa@nixpkgs.nixlore.dev>
In-Reply-To: <371505@nixpkgs.nixlore.dev>
References: <371505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371505/commits/df15ebc8d9aa5c3498d2989daac7b350deccd639
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/homepage-dashboard/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/homepage-dashboard/default.nix b/pkgs/servers/homepage-dashboard/default.nix
index a71f9eadefe3..2fc939ae1fb1 100644
--- a/pkgs/servers/homepage-dashboard/default.nix
+++ b/pkgs/servers/homepage-dashboard/default.nix
@@ -10,7 +10,6 @@
   nixosTests,
   enableLocalIcons ? false,
   nix-update-script,
-  git,
 }:
 let
   dashboardIcons = fetchFromGitHub {
