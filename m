From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/tools/misc/google-cloud-bigtable-tool/default.nix
Date: Sun, 15 Oct 2023 19:04:29 +0000
Message-ID: <261259.patch.0365ed6aab62@nixpkgs.nixlore.dev>
In-Reply-To: <261259@nixpkgs.nixlore.dev>
References: <261259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261259/commits/0365ed6aab6231410f731778d87a7acdec015f50
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove platforms meta attribute.
---
 pkgs/tools/misc/google-cloud-sql-proxy/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/google-cloud-sql-proxy/default.nix b/pkgs/tools/misc/google-cloud-sql-proxy/default.nix
index aa93c5be935f..7257f411d521 100644
--- a/pkgs/tools/misc/google-cloud-sql-proxy/default.nix
+++ b/pkgs/tools/misc/google-cloud-sql-proxy/default.nix
@@ -35,7 +35,6 @@ buildGoModule rec {
     homepage = "https://github.com/GoogleCloudPlatform/cloud-sql-proxy";
     license = licenses.asl20;
     maintainers = with maintainers; [ nicknovitski totoroot ];
-    platforms = platforms.all;
     mainProgram = "cloud-sql-proxy";
   };
 }
