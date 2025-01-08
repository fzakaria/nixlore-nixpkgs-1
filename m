From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stenc: enable tests
Date: Wed, 08 Jan 2025 22:42:56 +0000
Message-ID: <372236.patch.1b11f871e53c@nixpkgs.nixlore.dev>
In-Reply-To: <372236@nixpkgs.nixlore.dev>
References: <372236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372236/commits/1b11f871e53cd3385251bcbb58848ee6948858f3
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stenc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/st/stenc/package.nix b/pkgs/by-name/st/stenc/package.nix
index 0810cf135b77..404fc89b303f 100644
--- a/pkgs/by-name/st/stenc/package.nix
+++ b/pkgs/by-name/st/stenc/package.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation rec {
     pandoc
   ];
 
+  doCheck = true;
+
   passthru.updateScript = gitUpdater { };
 
   meta = {
