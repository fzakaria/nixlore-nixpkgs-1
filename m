From: "Tim Oudesluijs-Zelle" <tim@oudesluijszelle.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gmic: fix syntax error by adding missing closing brace
Date: Wed, 12 Feb 2025 11:15:56 +0000
Message-ID: <381431.patch.281be09a52f7@nixpkgs.nixlore.dev>
In-Reply-To: <381431@nixpkgs.nixlore.dev>
References: <381431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381431/commits/281be09a52f7bffbf44e2b76bd6e3ee33f74ee66
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmic/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gm/gmic/package.nix b/pkgs/by-name/gm/gmic/package.nix
index 72a02ff059fa..d58b46e19fce 100644
--- a/pkgs/by-name/gm/gmic/package.nix
+++ b/pkgs/by-name/gm/gmic/package.nix
@@ -145,3 +145,4 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "gmic";
     license = lib.licenses.cecill21;
     maintainers = [ lib.maintainers.timoteuszelle ];
+});
