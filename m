From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxMainline: 1.27.2 -> 1.27.3
Date: Mon, 09 Dec 2024 21:42:52 +0000
Message-ID: <363735.patch.3de99eb96a52@nixpkgs.nixlore.dev>
In-Reply-To: <363735@nixpkgs.nixlore.dev>
References: <363735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363735/commits/3de99eb96a52183dd238cafee311777afb9eb205
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://nginx.org/en/CHANGES
(cherry picked from commit 44636db274cb81d91d6970a531353adcf383ed39)
---
 pkgs/servers/http/nginx/mainline.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/mainline.nix b/pkgs/servers/http/nginx/mainline.nix
index 97da62f5af4b..cd314ea48f8f 100644
--- a/pkgs/servers/http/nginx/mainline.nix
+++ b/pkgs/servers/http/nginx/mainline.nix
@@ -1,6 +1,6 @@
 { callPackage, ... }@args:
 
 callPackage ./generic.nix args {
-  version = "1.27.2";
-  hash = "sha256-qR7Pw6CzosFBOvymJ72IbXbgQUuBytD7eHKpZVobJfo=";
+  version = "1.27.3";
+  hash = "sha256-uiOpVo9EIDa2HNDim9ZqR7kGNO+pHgss8tcZBXqbeQM=";
 }
