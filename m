From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] collabora-online: enable parallel building
Date: Thu, 27 Mar 2025 05:47:50 +0000
Message-ID: <393618.patch.57b4e9ba431b@nixpkgs.nixlore.dev>
In-Reply-To: <393618@nixpkgs.nixlore.dev>
References: <393618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393618/commits/57b4e9ba431bf5baac125189fea0c5994e9ce514
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/collabora-online/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/collabora-online/package.nix b/pkgs/by-name/co/collabora-online/package.nix
index eff66f26cb1d..94d7e16841cf 100644
--- a/pkgs/by-name/co/collabora-online/package.nix
+++ b/pkgs/by-name/co/collabora-online/package.nix
@@ -56,6 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
     zstd
   ];
 
+  enableParallelBuilding = true;
+
   configureFlags = [
     "--disable-setcap"
     "--disable-werror"
