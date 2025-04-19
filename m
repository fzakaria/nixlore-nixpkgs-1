From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hollywood: remove duplicated tool
Date: Sat, 19 Apr 2025 01:47:29 +0000
Message-ID: <399918.patch.1f0fee5e330e@nixpkgs.nixlore.dev>
In-Reply-To: <399918@nixpkgs.nixlore.dev>
References: <399918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399918/commits/1f0fee5e330e9069daf0ce6b0df9dd58a8d7f1dd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hollywood/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/hollywood/default.nix b/pkgs/applications/misc/hollywood/default.nix
index db9319000752..3761121dabd3 100644
--- a/pkgs/applications/misc/hollywood/default.nix
+++ b/pkgs/applications/misc/hollywood/default.nix
@@ -60,7 +60,6 @@ stdenv.mkDerivation {
         pygments
         moreutils
         util-linux
-        jp2a
         man
         mplayer
         openssh
