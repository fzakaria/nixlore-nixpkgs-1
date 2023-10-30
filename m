From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pterm: mark as broken on Darwin
Date: Mon, 30 Oct 2023 02:45:17 +0000
Message-ID: <264288.patch.aba1457d5b56@nixpkgs.nixlore.dev>
In-Reply-To: <264288@nixpkgs.nixlore.dev>
References: <264288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264288/commits/aba1457d5b56cc5bf05f04206a10b944ccbf33c0
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pt/pterm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pt/pterm/package.nix b/pkgs/by-name/pt/pterm/package.nix
index 242491f64761..c0d96e44f124 100644
--- a/pkgs/by-name/pt/pterm/package.nix
+++ b/pkgs/by-name/pt/pterm/package.nix
@@ -43,5 +43,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ sarcasticadmin ];
     mainProgram = "pterm";
     platforms = platforms.unix;
+    broken = stdenv.isDarwin;
   };
 }
