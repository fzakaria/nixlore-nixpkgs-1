From: "Sergei Zimmerman" <xokdvium@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] eztrace: add meta.homepage
Date: Tue, 11 Mar 2025 00:12:14 +0000
Message-ID: <388855.patch.66a1d99b3faa@nixpkgs.nixlore.dev>
In-Reply-To: <388855@nixpkgs.nixlore.dev>
References: <388855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388855/commits/66a1d99b3faa64459a9de4461ebd539ac6a6965e
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ez/eztrace/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ez/eztrace/package.nix b/pkgs/by-name/ez/eztrace/package.nix
index a541c3b85792..8ccebfc8396c 100644
--- a/pkgs/by-name/ez/eztrace/package.nix
+++ b/pkgs/by-name/ez/eztrace/package.nix
@@ -71,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Tool that aims at generating automatically execution trace from HPC programs";
+    homepage = "https://eztrace.gitlab.io/eztrace/index.html";
     license = lib.licenses.cecill-b;
     maintainers = [ lib.maintainers.xokdvium ];
     mainProgram = "eztrace";
