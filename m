From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] scap-security-guide: add setuptools to build inputs
Date: Sun, 23 Feb 2025 17:44:25 +0000
Message-ID: <384569.patch.f3e37c6b3aa4@nixpkgs.nixlore.dev>
In-Reply-To: <384569@nixpkgs.nixlore.dev>
References: <384569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384569/commits/f3e37c6b3aa4d8baf5eef5bc2d794d178e793bd2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scap-security-guide/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sc/scap-security-guide/package.nix b/pkgs/by-name/sc/scap-security-guide/package.nix
index d084aa2bb594..3c7c1a1c8a33 100755
--- a/pkgs/by-name/sc/scap-security-guide/package.nix
+++ b/pkgs/by-name/sc/scap-security-guide/package.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs =
     with python3Packages;
     [
+      setuptools
       sphinx
       sphinxcontrib-jinjadomain
       sphinx-rtd-theme
