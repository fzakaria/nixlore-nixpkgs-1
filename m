From: "Schweber" <64630479+Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdrop: 0.7.7 -> 0.7.8
Date: Tue, 24 Jun 2025 14:34:49 +0000
Message-ID: <419587.patch.5a38cc1ae133@nixpkgs.nixlore.dev>
In-Reply-To: <419587@nixpkgs.nixlore.dev>
References: <419587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419587/commits/5a38cc1ae133c857e230c1d9d1ca61ae188c0648
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdrop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hd/hdrop/package.nix b/pkgs/by-name/hd/hdrop/package.nix
index a7aaf315e818..3d5a8b7d237a 100644
--- a/pkgs/by-name/hd/hdrop/package.nix
+++ b/pkgs/by-name/hd/hdrop/package.nix
@@ -15,13 +15,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "hdrop";
-  version = "0.7.7";
+  version = "0.7.8";
 
   src = fetchFromGitHub {
     owner = "Schweber";
     repo = "hdrop";
     rev = "v${version}";
-    hash = "sha256-T+hyC3YfTMn5txFlFbm/+wKWj21vuwIN5lfe+iiAm8c=";
+    hash = "sha256-JlfSGJBN3aJnZcN8aY464mmADP5boenGQzOxv2sswGc=";
   };
 
   nativeBuildInputs = [
