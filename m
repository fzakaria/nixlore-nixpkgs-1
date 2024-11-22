From: "DetermineAbsurd" <12719642+DetermineAbsurd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Gitnuro 1.3.1 -> 1.4.2
Date: Fri, 22 Nov 2024 03:15:45 +0000
Message-ID: <358051.patch.eda00fd1440d@nixpkgs.nixlore.dev>
In-Reply-To: <358051@nixpkgs.nixlore.dev>
References: <358051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358051/commits/eda00fd1440d659fc86b04040aae0d6777f7ba4d
X-GitHub-Login: DetermineAbsurd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitnuro/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitnuro/package.nix b/pkgs/by-name/gi/gitnuro/package.nix
index 8809f748e6b7..f1e6f8e2cb4a 100644
--- a/pkgs/by-name/gi/gitnuro/package.nix
+++ b/pkgs/by-name/gi/gitnuro/package.nix
@@ -10,18 +10,18 @@
 
 stdenv.mkDerivation rec {
   pname = "gitnuro";
-  version = "1.3.1";
+  version = "1.4.2";
 
   src = fetchurl (
     if stdenv.hostPlatform.system == "x86_64-linux" then
     {
       url = "https://github.com/JetpackDuba/Gitnuro/releases/download/v${version}/Gitnuro-linux-x86_64-${version}.jar";
-      hash = "sha256-7yne9dD/7VT+H4tIBJvpOf8ksECCpoNAa8TSmFmjYMw=";
+      hash = "sha256-1lwuLPR6b1+I2SWaYaVrZkMcYVRAf1R7j/AwjQf03UM=";
     }
     else if stdenv.hostPlatform.system == "aarch64-linux" then
     {
       url = "https://github.com/JetpackDuba/Gitnuro/releases/download/v${version}/Gitnuro-linux-arm_aarch64-${version}.jar";
-      hash = "sha256-6TRQfIhaKBjNPn3tEVWoUF92JAmwlHUtQZE8gKEZ/ZI=";
+      hash = "sha256-wnHW1YK4FKi5EDF/E0S+yr0tugtv3qVlCbT3+x9bM8s=";
     }
     else throw "Unsupported architecture: ${stdenv.hostPlatform.system}"
   );
