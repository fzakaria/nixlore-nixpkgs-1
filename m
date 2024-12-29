From: "Igor Rzegocki" <igor@rzegocki.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] workrave: remove meta.broken (it compiles fine on aarch64 now)
Date: Sun, 29 Dec 2024 17:27:06 +0000
Message-ID: <369189.patch.7c3253213116@nixpkgs.nixlore.dev>
In-Reply-To: <369189@nixpkgs.nixlore.dev>
References: <369189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369189/commits/7c3253213116df7029c494bb26c29116b0494ae3
X-GitHub-Login: ajgon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/workrave/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/wo/workrave/package.nix b/pkgs/by-name/wo/workrave/package.nix
index d885d579cd7b..8394c19a0b9f 100644
--- a/pkgs/by-name/wo/workrave/package.nix
+++ b/pkgs/by-name/wo/workrave/package.nix
@@ -84,7 +84,6 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   meta = with lib; {
-    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
     description = "Program to help prevent Repetitive Strain Injury";
     mainProgram = "workrave";
     longDescription = ''
