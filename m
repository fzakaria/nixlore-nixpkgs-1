From: "mr360" <qd0097@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] refactor: remove trailing whitespaces
Date: Fri, 01 Dec 2023 09:58:47 +0000
Message-ID: <271392.patch.b9c07babc387@nixpkgs.nixlore.dev>
In-Reply-To: <271392@nixpkgs.nixlore.dev>
References: <271392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271392/commits/b9c07babc3877d0aca41783264374440d6b09468
X-GitHub-Login: mr360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/devcontainers-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/devcontainers-cli/default.nix b/pkgs/development/tools/devcontainers-cli/default.nix
index 8501c49d2547..3942d3aee615 100644
--- a/pkgs/development/tools/devcontainers-cli/default.nix
+++ b/pkgs/development/tools/devcontainers-cli/default.nix
@@ -4,14 +4,14 @@
   fetchzip,
   nodejs_18
 }:
-let 
+let
   pname = "devcontainers-cli";
   version = "0.54.1";
   hash = "sha256-L6sVDmKuFmrf9Bm9M54ABmmWFVB8ZlqU+5gAeITBS1Q=";
 in
 stdenv.mkDerivation {
   inherit pname version;
-  
+
   src = fetchzip {
     inherit hash;
     url = "https://registry.npmjs.org/@devcontainers/cli/-/cli-${version}.tgz";
