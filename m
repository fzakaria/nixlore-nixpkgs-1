From: "Ludanta Spirito" <guardspirit@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Fix
Date: Sat, 15 Feb 2025 23:31:38 +0000
Message-ID: <382436.patch.64c6a2ae5eea@nixpkgs.nixlore.dev>
In-Reply-To: <382436@nixpkgs.nixlore.dev>
References: <382436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382436/commits/64c6a2ae5eeaac6e4297eaf1b52769a95f015d6b
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/modrinth-app/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/modrinth-app/package.nix b/pkgs/by-name/mo/modrinth-app/package.nix
index 494651fecd15..382db0755941 100644
--- a/pkgs/by-name/mo/modrinth-app/package.nix
+++ b/pkgs/by-name/mo/modrinth-app/package.nix
@@ -34,7 +34,7 @@ symlinkJoin {
 
   nativeBuildInputs = [ wrapGAppsHook4 ];
 
-  buildInputs = [ glib-networking gsettings-desktop-schemas ];
+  buildInputs = [ glib-networking ];
 
   runtimeDependencies = lib.optionalString stdenv.hostPlatform.isLinux (
     lib.makeLibraryPath [
