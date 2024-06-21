From: "Astrid Yu" <astrid@astrid.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] caligula: mark darwin as no longer broken
Date: Fri, 21 Jun 2024 04:55:57 +0000
Message-ID: <321426.patch.089952b7f31a@nixpkgs.nixlore.dev>
In-Reply-To: <321426@nixpkgs.nixlore.dev>
References: <321426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321426/commits/089952b7f31a1b6ca040afaf76a9c4b390da1eac
X-GitHub-Login: ifd3f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caligula/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ca/caligula/package.nix b/pkgs/by-name/ca/caligula/package.nix
index a97fa34fd020..8deb9c61a113 100644
--- a/pkgs/by-name/ca/caligula/package.nix
+++ b/pkgs/by-name/ca/caligula/package.nix
@@ -35,8 +35,6 @@ rustPlatform.buildRustPackage rec {
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ ifd3f sodiboo ];
     platforms = platforms.linux ++ platforms.darwin;
-    # https://github.com/ifd3f/caligula/issues/105
-    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "caligula";
   };
 }
