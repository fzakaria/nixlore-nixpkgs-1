From: "Thomas Singer" <tmssngr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] smartgithg: fix description, add long description
Date: Tue, 25 Feb 2025 11:24:15 +0000
Message-ID: <384989.patch.2add8a032e90@nixpkgs.nixlore.dev>
In-Reply-To: <384989@nixpkgs.nixlore.dev>
References: <384989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384989/commits/2add8a032e9082c8e65356ab7ed3db1e3e8d3605
X-GitHub-Login: tmssngr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mercurial and SVN are not supported since a couple of versions
---
 pkgs/by-name/sm/smartgithg/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/smartgithg/package.nix b/pkgs/by-name/sm/smartgithg/package.nix
index cae009d14bd1..9a2e6d34501b 100644
--- a/pkgs/by-name/sm/smartgithg/package.nix
+++ b/pkgs/by-name/sm/smartgithg/package.nix
@@ -101,7 +101,11 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    description = "GUI for Git, Mercurial, Subversion";
+    description = "Git GUI client";
+    longDescription = ''
+      SmartGit is a multi-platform Git GUI client, free to use for active Open Source developers and users from academic institutions.
+      Command line Git is required.
+    '';
     homepage = "https://www.syntevo.com/smartgit/";
     changelog = "https://www.syntevo.com/smartgit/changelog.txt";
     license = lib.licenses.unfree;
