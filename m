From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wl-clipboard-rs: add myself as maintainer
Date: Sat, 16 Mar 2024 15:03:13 +0000
Message-ID: <296442.patch.22663c585e4d@nixpkgs.nixlore.dev>
In-Reply-To: <296442@nixpkgs.nixlore.dev>
References: <296442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296442/commits/22663c585e4d82f6128fc631e3542b48cb5d6bbb
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-clipboard-rs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wl/wl-clipboard-rs/package.nix b/pkgs/by-name/wl/wl-clipboard-rs/package.nix
index 04065cfcdc39..509845a637ee 100644
--- a/pkgs/by-name/wl/wl-clipboard-rs/package.nix
+++ b/pkgs/by-name/wl/wl-clipboard-rs/package.nix
@@ -54,6 +54,6 @@ rustPlatform.buildRustPackage rec {
     platforms = platforms.linux;
     license = with licenses; [ asl20 mit ];
     mainProgram = "wl-clip";
-    maintainers = with maintainers; [ thiagokokada ];
+    maintainers = with maintainers; [ thiagokokada donovanglover ];
   };
 }
