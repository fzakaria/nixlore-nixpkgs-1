From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mmseqs2: add meta.changelog
Date: Sun, 19 Jan 2025 04:22:59 +0000
Message-ID: <374958.patch.f430d897ca2f@nixpkgs.nixlore.dev>
In-Reply-To: <374958@nixpkgs.nixlore.dev>
References: <374958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374958/commits/f430d897ca2ffbfaa3cc7e688e5a745623cf7bfc
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmseqs2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mm/mmseqs2/package.nix b/pkgs/by-name/mm/mmseqs2/package.nix
index fe4dae8f2547..dfbfc21be257 100644
--- a/pkgs/by-name/mm/mmseqs2/package.nix
+++ b/pkgs/by-name/mm/mmseqs2/package.nix
@@ -89,6 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Ultra fast and sensitive sequence search and clustering suite";
     mainProgram = "mmseqs";
     homepage = "https://mmseqs.com/";
+    changelog = "https://github.com/soedinglab/MMseqs2/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ natsukium ];
     platforms = platforms.unix;
