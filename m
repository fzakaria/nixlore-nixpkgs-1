From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] rs: remove code for macOS < 11
Date: Sat, 04 Jan 2025 22:11:00 +0000
Message-ID: <370995.patch.2931f3f2512d@nixpkgs.nixlore.dev>
In-Reply-To: <370995@nixpkgs.nixlore.dev>
References: <370995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370995/commits/2931f3f2512deb2366289ff2793f3596fa3c8aae
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rs/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/rs/rs/package.nix b/pkgs/by-name/rs/rs/package.nix
index 35596386ecab..a6e58905a25f 100644
--- a/pkgs/by-name/rs/rs/package.nix
+++ b/pkgs/by-name/rs/rs/package.nix
@@ -69,6 +69,5 @@ stdenv.mkDerivation rec {
     license = licenses.bsd3;
     maintainers = with maintainers; [ AndersonTorres ];
     platforms = platforms.unix;
-    broken = stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isDarwin; # missing strtonum()
   };
 }
