From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmp-library: init at 3.0.0
Date: Tue, 03 Jun 2025 17:22:40 +0000
Message-ID: <405747.r2893425549@nixpkgs.nixlore.dev>
In-Reply-To: <405747@nixpkgs.nixlore.dev>
References: <405747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405747#pullrequestreview-2893425549
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

### Review 2
- Revise description.
```patch
diff --git a/pkgs/by-name/pm/pmp-library/package.nix b/pkgs/by-name/pm/pmp-library/package.nix
index 2f8a95c038fd..1a7a5bc10202 100644
--- a/pkgs/by-name/pm/pmp-library/package.nix
+++ b/pkgs/by-name/pm/pmp-library/package.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };

   meta = {
-    description = "Polygon Mesh Processing Library";
+    description = "Library for processing and visualizing polygon surface meshes";
     longDescription = ''
       The Polygon Mesh Processing Library is a modern C++ open-source
       library for processing and visualizing polygon surface meshes.
```
