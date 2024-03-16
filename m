From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] srb2kart: add myself as maintainer
Date: Sat, 16 Mar 2024 10:24:31 +0000
Message-ID: <296382.patch.a3ecd67e9343@nixpkgs.nixlore.dev>
In-Reply-To: <296382@nixpkgs.nixlore.dev>
References: <296382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296382/commits/a3ecd67e934308b1133e6fb3a9c2558e6c7ed75a
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srb2kart/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sr/srb2kart/package.nix b/pkgs/by-name/sr/srb2kart/package.nix
index 441ffd284a0d..ffedfa794248 100644
--- a/pkgs/by-name/sr/srb2kart/package.nix
+++ b/pkgs/by-name/sr/srb2kart/package.nix
@@ -82,6 +82,6 @@ in stdenv.mkDerivation {
     homepage = "https://mb.srb2.org/threads/srb2kart.25868/";
     platforms = platforms.linux;
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ viric ];
+    maintainers = with maintainers; [ viric donovanglover ];
   };
 }
