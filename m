From: =?utf-8?q?=E7=BA=B3=E8=A5=BF=E5=A6=B2_=C2=B7_Nahida?= <me@nahida.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zashboard: init at 1.62.1
Date: Sun, 09 Feb 2025 15:15:00 +0000
Message-ID: <380654.patch.c6ca3ef79187@nixpkgs.nixlore.dev>
In-Reply-To: <380654@nixpkgs.nixlore.dev>
References: <380654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380654/commits/c6ca3ef79187bfaad4063ac8758d36bf43334021
X-GitHub-Login: Buer-Nahida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zashboard/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/za/zashboard/package.nix b/pkgs/by-name/za/zashboard/package.nix
index 516674ba1819..3491ffa89750 100644
--- a/pkgs/by-name/za/zashboard/package.nix
+++ b/pkgs/by-name/za/zashboard/package.nix
@@ -50,5 +50,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Zephyruso/zashboard";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ Buer-Nahida ];
   };
 }
