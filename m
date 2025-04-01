From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] synapse-admin: add meta.changelog
Date: Tue, 01 Apr 2025 20:09:40 +0000
Message-ID: <395273.patch.7c0b894e3d9d@nixpkgs.nixlore.dev>
In-Reply-To: <395273@nixpkgs.nixlore.dev>
References: <395273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395273/commits/7c0b894e3d9d98cdda81ca9eb131708339a77182
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/synapse-admin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sy/synapse-admin/package.nix b/pkgs/by-name/sy/synapse-admin/package.nix
index 6fdb92e96d17..b7d050e645ef 100644
--- a/pkgs/by-name/sy/synapse-admin/package.nix
+++ b/pkgs/by-name/sy/synapse-admin/package.nix
@@ -129,6 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Admin UI for Synapse Homeservers";
     homepage = "https://github.com/Awesome-Technologies/synapse-admin";
+    changelog = "https://github.com/Awesome-Technologies/synapse-admin/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     platforms = [
       "x86_64-linux"
