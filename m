From: "Tim Oudesluijs-Zelle" <tim@oudesluijszelle.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gmic: fix package syntax by removing trailing semicolon
Date: Wed, 12 Feb 2025 11:15:57 +0000
Message-ID: <381431.patch.3cc46bf77c2d@nixpkgs.nixlore.dev>
In-Reply-To: <381431@nixpkgs.nixlore.dev>
References: <381431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381431/commits/3cc46bf77c2d8da6580df04083cc4666e7882220
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmic/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gm/gmic/package.nix b/pkgs/by-name/gm/gmic/package.nix
index d58b46e19fce..44b39a4da514 100644
--- a/pkgs/by-name/gm/gmic/package.nix
+++ b/pkgs/by-name/gm/gmic/package.nix
@@ -145,4 +145,5 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "gmic";
     license = lib.licenses.cecill21;
     maintainers = [ lib.maintainers.timoteuszelle ];
-});
+  };
+})
