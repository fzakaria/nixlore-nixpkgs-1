From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prefer-remote-fetch: add mkNugetSource
Date: Fri, 13 Dec 2024 14:16:18 +0000
Message-ID: <364932.patch.b6345143a181@nixpkgs.nixlore.dev>
In-Reply-To: <364932@nixpkgs.nixlore.dev>
References: <364932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364932/commits/b6345143a181e2fb92ec20de8340bc95acd579b9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/prefer-remote-fetch/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/prefer-remote-fetch/default.nix b/pkgs/build-support/prefer-remote-fetch/default.nix
index 3257e7000fe3..47b633da8faf 100644
--- a/pkgs/build-support/prefer-remote-fetch/default.nix
+++ b/pkgs/build-support/prefer-remote-fetch/default.nix
@@ -23,4 +23,5 @@ self: super: {
   fetchs3 = args: super.fetchs3 ({ preferLocalBuild = false; } // args);
   fetchsvn = args: super.fetchsvn ({ preferLocalBuild = false; } // args);
   fetchurl = args: super.fetchurl ({ preferLocalBuild = false; } // args);
+  mkNugetSource = args: super.mkNugetSource ({ preferLocalBuild = false; } // args);
 }
