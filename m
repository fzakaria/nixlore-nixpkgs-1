From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] fider-frontend: add `dontBuild = true;`
Date: Wed, 22 May 2024 15:52:00 +0000
Message-ID: <313713.patch.9584ad4bb26f@nixpkgs.nixlore.dev>
In-Reply-To: <313713@nixpkgs.nixlore.dev>
References: <313713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313713/commits/9584ad4bb26f690ae9c2fc4b608466608b460365
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fider/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fi/fider/package.nix b/pkgs/by-name/fi/fider/package.nix
index 38cf86259d7d..bd5036dd32dd 100644
--- a/pkgs/by-name/fi/fider/package.nix
+++ b/pkgs/by-name/fi/fider/package.nix
@@ -47,6 +47,7 @@ let
     pname = "fider-frontend";
 
     dontNpmBuild = true;
+    dontBuild = true; # It requires godotenv to be installed - which I don't really know how to do
 
     nativeBuildInputs = [
       esbuild'
