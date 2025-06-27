From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] fastnlo-toolkit: mark broken on darwin
Date: Fri, 27 Jun 2025 07:35:00 +0000
Message-ID: <420458.patch.e071ddf04831@nixpkgs.nixlore.dev>
In-Reply-To: <420458@nixpkgs.nixlore.dev>
References: <420458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420458/commits/e071ddf04831b8addb2a69bffe3242b8c1f70a0f
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastnlo-toolkit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fa/fastnlo-toolkit/package.nix b/pkgs/by-name/fa/fastnlo-toolkit/package.nix
index 77c605f5d363..aa5e76c036d3 100644
--- a/pkgs/by-name/fa/fastnlo-toolkit/package.nix
+++ b/pkgs/by-name/fa/fastnlo-toolkit/package.nix
@@ -105,5 +105,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ veprbl ];
     platforms = platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
