From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] azure-storage-azcopy: maintainers: drop colemickens
Date: Mon, 23 Dec 2024 19:01:35 +0000
Message-ID: <367728.patch.ad7b1030dbaa@nixpkgs.nixlore.dev>
In-Reply-To: <367728@nixpkgs.nixlore.dev>
References: <367728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367728/commits/ad7b1030dbaa913b0e7a1955c55eccaed8954933
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-storage-azcopy/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/az/azure-storage-azcopy/package.nix b/pkgs/by-name/az/azure-storage-azcopy/package.nix
index bb79410bb326..3eda1619b870 100644
--- a/pkgs/by-name/az/azure-storage-azcopy/package.nix
+++ b/pkgs/by-name/az/azure-storage-azcopy/package.nix
@@ -30,9 +30,6 @@ buildGoModule rec {
     homepage = "https://github.com/Azure/azure-storage-azcopy";
     changelog = "https://github.com/Azure/azure-storage-azcopy/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [
-      colemickens
-      kashw2
-    ];
+    maintainers = with maintainers; [ kashw2 ];
   };
 }
