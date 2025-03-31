From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deskflow: add maintainer
Date: Mon, 31 Mar 2025 02:39:05 +0000
Message-ID: <394769.patch.13b4d6ebe886@nixpkgs.nixlore.dev>
In-Reply-To: <394769@nixpkgs.nixlore.dev>
References: <394769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394769/commits/13b4d6ebe88634c3692dea53f7a6d8d1c9d3abb2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deskflow/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
index c2fe3d22ce30..40af558ebda8 100644
--- a/pkgs/by-name/de/deskflow/package.nix
+++ b/pkgs/by-name/de/deskflow/package.nix
@@ -110,7 +110,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/deskflow/deskflow";
     description = "Share one mouse and keyboard between multiple computers on Windows, macOS and Linux";
     mainProgram = "deskflow";
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ flacks ];
     license = with lib; [
       licenses.gpl2Plus
       licenses.openssl
