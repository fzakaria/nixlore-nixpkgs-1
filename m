From: "h4rl" <h4rldev@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ja2-stracciatella: mark as broken
Date: Mon, 26 May 2025 09:50:42 +0000
Message-ID: <411069.patch.f29a5f158bbc@nixpkgs.nixlore.dev>
In-Reply-To: <411069@nixpkgs.nixlore.dev>
References: <411069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411069/commits/f29a5f158bbc56a2f84ed13a352c8a2316d3f7b8
X-GitHub-Login: h4rldev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/ja2-stracciatella/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ja/ja2-stracciatella/package.nix b/pkgs/by-name/ja/ja2-stracciatella/package.nix
index 3fb6f4dea863..5ced41656169 100644
--- a/pkgs/by-name/ja/ja2-stracciatella/package.nix
+++ b/pkgs/by-name/ja/ja2-stracciatella/package.nix
@@ -101,6 +101,8 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
+    # Fails to build on x86_64-linux as of 2025-03-16 and potentially earlier
+    broken = true;
     description = "Jagged Alliance 2, with community fixes";
     license = "SFI Source Code license agreement";
     homepage = "https://ja2-stracciatella.github.io/";
