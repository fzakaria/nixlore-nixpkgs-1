From: "eymeric" <eymericdechelette@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hyperhdr: add eymeric as maintainer
Date: Wed, 16 Apr 2025 06:10:39 +0000
Message-ID: <399079.patch.650017cd9824@nixpkgs.nixlore.dev>
In-Reply-To: <399079@nixpkgs.nixlore.dev>
References: <399079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399079/commits/650017cd982414f652b380e4e5b9da0d0a2061e6
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyperhdr/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hyperhdr/package.nix b/pkgs/by-name/hy/hyperhdr/package.nix
index 05c4437839f3..f1d593c06ffd 100644
--- a/pkgs/by-name/hy/hyperhdr/package.nix
+++ b/pkgs/by-name/hy/hyperhdr/package.nix
@@ -90,7 +90,10 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/awawa-dev/HyperHDR";
     changelog = "https://github.com/awawa-dev/HyperHDR/blob/${src.rev}/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = with maintainers; [ hexa ];
+    maintainers = with maintainers; [
+      hexa
+      eymeric
+    ];
     mainProgram = "hyperhdr";
     platforms = platforms.linux;
   };
