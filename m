From: "melvyn" <melvyn2@dnsense.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] megasync: change license from `unfree` to `unfreeRedistributable`
Date: Mon, 17 Mar 2025 21:55:57 +0000
Message-ID: <390778.patch.25dd456cf9c7@nixpkgs.nixlore.dev>
In-Reply-To: <390778@nixpkgs.nixlore.dev>
References: <390778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390778/commits/25dd456cf9c7d3b8675780ea049163142f5adbea
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/megasync/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/megasync/package.nix b/pkgs/by-name/me/megasync/package.nix
index 54f7c64d1b6a..1f28e9484b20 100644
--- a/pkgs/by-name/me/megasync/package.nix
+++ b/pkgs/by-name/me/megasync/package.nix
@@ -141,7 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://mega.nz/";
     downloadPage = "https://github.com/meganz/MEGAsync";
     changelog = "https://github.com/meganz/MEGAsync/releases/tag/v${finalAttrs.version}_Linux";
-    license = lib.licenses.unfree;
+    license = lib.licenses.unfreeRedistributable;
     platforms = [
       "i686-linux"
       "x86_64-linux"
