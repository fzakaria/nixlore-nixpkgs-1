From: "Thomas Singer" <tmssngr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] smartgit: remove outdated category "Application"
Date: Tue, 25 Feb 2025 11:24:18 +0000
Message-ID: <384989.patch.39cb1880af59@nixpkgs.nixlore.dev>
In-Reply-To: <384989@nixpkgs.nixlore.dev>
References: <384989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384989/commits/39cb1880af593f487e30fff807311ecbc320b6bd
X-GitHub-Login: tmssngr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smartgit/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sm/smartgit/package.nix b/pkgs/by-name/sm/smartgit/package.nix
index 94b87f0118c0..a833e4d0ff05 100644
--- a/pkgs/by-name/sm/smartgit/package.nix
+++ b/pkgs/by-name/sm/smartgit/package.nix
@@ -86,7 +86,6 @@ stdenv.mkDerivation (finalAttrs: {
     icon = "smartgit";
     desktopName = "SmartGit";
     categories = [
-      "Application"
       "Development"
       "RevisionControl"
     ];
