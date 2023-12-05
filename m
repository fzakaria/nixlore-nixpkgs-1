From: "nzbr" <900Zebra@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xstow: unmark as broken on darwin
Date: Tue, 05 Dec 2023 23:21:19 +0000
Message-ID: <272377.patch.2d79d9961207@nixpkgs.nixlore.dev>
In-Reply-To: <272377@nixpkgs.nixlore.dev>
References: <272377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272377/commits/2d79d99612071b24176aa9a7426b4e702f59602c
X-GitHub-Login: nzbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/xstow/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/xstow/default.nix b/pkgs/tools/misc/xstow/default.nix
index e03d8af4d35b..e40cffb51659 100644
--- a/pkgs/tools/misc/xstow/default.nix
+++ b/pkgs/tools/misc/xstow/default.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/majorkingleo/xstow";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ nzbr ];
-    broken = stdenv.isDarwin;
     platforms = platforms.unix;
   };
 }
