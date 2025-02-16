From: "Adminy" <22717869+adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/by-name/su/surrealdb/package.nix
Date: Sun, 16 Feb 2025 08:39:20 +0000
Message-ID: <382512.patch.7402a62392d1@nixpkgs.nixlore.dev>
In-Reply-To: <382512@nixpkgs.nixlore.dev>
References: <382512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382512/commits/7402a62392d16d84317256cc0cac12de3dd53587
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: raf <raf@notashelf.dev>
---
 pkgs/by-name/su/surrealdb/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/su/surrealdb/package.nix b/pkgs/by-name/su/surrealdb/package.nix
index 2711eb83c15c..d072b61769ef 100644
--- a/pkgs/by-name/su/surrealdb/package.nix
+++ b/pkgs/by-name/su/surrealdb/package.nix
@@ -21,6 +21,7 @@
     hash = "sha256-gsIeoxSfbHHSdpPn6xAB/t5w3cLtpu6MjTuf5xsI6wI=";
   };
 
+	useFetchCargoVendor = true;
   cargoHash = "sha256-OXcQsDCiT3seMQhyKEKfC8pcd4MXwbql5+ZDGGkhPMI=";
 
   # error: linker `aarch64-linux-gnu-gcc` not found
