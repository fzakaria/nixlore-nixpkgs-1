From: "Finn Landweber" <finn@landweber.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sedutil: add meta.mainProgram
Date: Sat, 25 Jan 2025 19:06:36 +0000
Message-ID: <376780.patch.6918e71b3e97@nixpkgs.nixlore.dev>
In-Reply-To: <376780@nixpkgs.nixlore.dev>
References: <376780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376780/commits/6918e71b3e97e56cdd2cb7d911de65e962e960c4
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sedutil/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/sedutil/package.nix b/pkgs/by-name/se/sedutil/package.nix
index 5b731b962069..946b40c512b8 100644
--- a/pkgs/by-name/se/sedutil/package.nix
+++ b/pkgs/by-name/se/sedutil/package.nix
@@ -42,5 +42,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.drivetrust.com";
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
+    mainProgram = "sedutil-cli";
   };
 }
