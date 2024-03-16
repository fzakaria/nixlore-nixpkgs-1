From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] srb2kart: add meta.mainProgram
Date: Sat, 16 Mar 2024 10:24:33 +0000
Message-ID: <296382.patch.8175377a57ff@nixpkgs.nixlore.dev>
In-Reply-To: <296382@nixpkgs.nixlore.dev>
References: <296382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296382/commits/8175377a57ff5965ebfc98e23d30191edc50ce52
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srb2kart/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sr/srb2kart/package.nix b/pkgs/by-name/sr/srb2kart/package.nix
index 0d518db0ecb7..a9602f712cc3 100644
--- a/pkgs/by-name/sr/srb2kart/package.nix
+++ b/pkgs/by-name/sr/srb2kart/package.nix
@@ -83,5 +83,6 @@ in stdenv.mkDerivation {
     platforms = platforms.linux;
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ viric donovanglover ];
+    mainProgram = "srb2kart";
   };
 }
