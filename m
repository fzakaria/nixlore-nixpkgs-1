From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/22] IsoBiscuit - Register package to top-level/all-packages.nix
Date: Thu, 06 Mar 2025 09:52:45 +0000
Message-ID: <387549.patch.b9aed0b7e3de@nixpkgs.nixlore.dev>
In-Reply-To: <387549@nixpkgs.nixlore.dev>
References: <387549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387549/commits/b9aed0b7e3de47a1c673b95e6094f32170dfc889
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a0c1d2af80c..b6b9b01139a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -964,7 +964,7 @@ with pkgs;
   };
 
   alice-tools-qt5 = libsForQt5.callPackage ../tools/games/alice-tools { };
-  isobiscuit = callPackage ../tools/virtualization/isobiscuit {};
+  isobiscuit = callPackage ../tools/virtualization/isobiscuit { };
 
   alice-tools-qt6 = qt6Packages.callPackage ../tools/games/alice-tools { };
 
