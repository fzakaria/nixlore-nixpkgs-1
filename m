From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] file: Add another comment regarding 5.46 issues
Date: Thu, 29 May 2025 14:41:02 +0000
Message-ID: <412095.patch.86def463e294@nixpkgs.nixlore.dev>
In-Reply-To: <412095@nixpkgs.nixlore.dev>
References: <412095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412095/commits/86def463e294bba6bfe816048a3e1600055377e0
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/file/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
index c9f0f0f859bf..1c79da3c65e3 100644
--- a/pkgs/tools/misc/file/default.nix
+++ b/pkgs/tools/misc/file/default.nix
@@ -38,8 +38,9 @@ stdenv.mkDerivation (finalAttrs: {
     # It is included in 5.46+, but we are not updating to it or a later version until:
     #
     # https://bugs.astron.com/view.php?id=622
+    # https://bugs.astron.com/view.php?id=638
     #
-    # is resolved. See also description of the bug here:
+    # are resolved. See also description of the 1st bug here:
     #
     # https://github.com/NixOS/nixpkgs/pull/402318#issuecomment-2881163359
     ./32-bit-time_t.patch
