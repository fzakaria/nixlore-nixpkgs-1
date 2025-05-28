From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papirus-folders: 1.13.1 -> 1.14.0
Date: Wed, 28 May 2025 20:14:35 +0000
Message-ID: <411873.patch.77f6d5cfbf4a@nixpkgs.nixlore.dev>
In-Reply-To: <411873@nixpkgs.nixlore.dev>
References: <411873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411873/commits/77f6d5cfbf4a76ca6036f4ed69694e3c87f041a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/papirus-folders/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/papirus-folders/package.nix b/pkgs/by-name/pa/papirus-folders/package.nix
index 11c08f69406a..e43337172e2a 100644
--- a/pkgs/by-name/pa/papirus-folders/package.nix
+++ b/pkgs/by-name/pa/papirus-folders/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "papirus-folders";
-  version = "1.13.1";
+  version = "1.14.0";
 
   src = fetchFromGitHub {
     owner = "PapirusDevelopmentTeam";
     repo = "papirus-folders";
     rev = "v${version}";
-    sha256 = "sha256-BY1hnAGz31Deffy/EGKy/nuPKmpAA0u8FzPYgr1Plfs=";
+    sha256 = "sha256-pkzYhE4dNqyl5TvXQqs915QzwZwsXtdAQ+4B29oe9LA=";
   };
 
   buildInputs = [
