From: "SailorSnoW" <sailorsnow@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] streamrip: 2.0.5 -> 2.1.0
Date: Mon, 10 Mar 2025 17:26:35 +0000
Message-ID: <388759.patch.bf0984c6ba79@nixpkgs.nixlore.dev>
In-Reply-To: <388759@nixpkgs.nixlore.dev>
References: <388759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388759/commits/bf0984c6ba794bd3299f070bc8c81cd54fbddc3d
X-GitHub-Login: SailorSnoW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/streamrip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/streamrip/package.nix b/pkgs/by-name/st/streamrip/package.nix
index 5f264606e8a4..4b84727083bd 100644
--- a/pkgs/by-name/st/streamrip/package.nix
+++ b/pkgs/by-name/st/streamrip/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "streamrip";
-  version = "2.0.5";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nathom";
     repo = "streamrip";
     rev = "v${version}";
-    hash = "sha256-KwMt89lOPGt6nX7ywliG/iAJ1WnG0CRPwhAVlPR85q0=";
+    hash = "sha256-Klrkz0U36EIGO2sNxTnKPACvvqu1sslLFFrQRjFdxiE=";
   };
 
   patches = [
