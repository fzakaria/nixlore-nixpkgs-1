From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdf: correct license
Date: Thu, 05 Jun 2025 00:32:30 +0000
Message-ID: <414096.patch.574c7506d6e2@nixpkgs.nixlore.dev>
In-Reply-To: <414096@nixpkgs.nixlore.dev>
References: <414096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414096/commits/574c7506d6e2a66e6d61bb43ff76a2fb9519c6ef
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changed its license to GPL-3.0-or-later
starting with version 0.2.0.

- https://github.com/itsjunetime/tdf/commit/b9a12650c6065411e18ed88f396f62c448fdfcbf
- https://github.com/itsjunetime/tdf/blob/v0.2.0/LICENSE

(cherry picked from commit 1290be592e237394baafa2c882e9cf5df54bc82f)
---
 pkgs/by-name/td/tdf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/td/tdf/package.nix b/pkgs/by-name/td/tdf/package.nix
index 26514d2d1305..c76fcaab1ce4 100644
--- a/pkgs/by-name/td/tdf/package.nix
+++ b/pkgs/by-name/td/tdf/package.nix
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage {
   meta = {
     description = "Tui-based PDF viewer";
     homepage = "https://github.com/itsjunetime/tdf";
-    license = lib.licenses.mpl20;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       luftmensch-luftmensch
       DieracDelta
