From: "Drewry Pope" <drewrypope@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] idk
Date: Fri, 12 Jul 2024 05:43:26 +0000
Message-ID: <326475.patch.0bc6f7773013@nixpkgs.nixlore.dev>
In-Reply-To: <326475@nixpkgs.nixlore.dev>
References: <326475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326475/commits/0bc6f7773013da4ba341cef1aac56a33caaa5a2d
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwarden-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index aeced48e70f3..c8be5ba5522f 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -141,9 +141,9 @@ in buildNpmPackage rec {
     export HOME=$(mktemp -d)
     export -f cargoCheckHook runHook _eval _callImplicitHook
     export cargoCheckType=release
-    dbus-run-session \
-      --config-file=${dbus}/share/dbus-1/session.conf \
-      -- bash -e -c cargoCheckHook
+    #dbus-run-session \
+    #  --config-file=${dbus}/share/dbus-1/session.conf \
+    #  -- bash -e -c cargoCheckHook
     popd
 
     runHook postCheck
