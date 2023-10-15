From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/tools/misc/google-cloud-bigtable-tool/default.nix
Date: Sun, 15 Oct 2023 19:04:28 +0000
Message-ID: <261259.patch.3b2f4e99db6a@nixpkgs.nixlore.dev>
In-Reply-To: <261259@nixpkgs.nixlore.dev>
References: <261259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261259/commits/3b2f4e99db6a0b3e25cca03d467279de8c842e41
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove platforms meta attribute.
---
 pkgs/tools/misc/google-cloud-bigtable-tool/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/google-cloud-bigtable-tool/default.nix b/pkgs/tools/misc/google-cloud-bigtable-tool/default.nix
index 80701dfae431..3c61159bf972 100644
--- a/pkgs/tools/misc/google-cloud-bigtable-tool/default.nix
+++ b/pkgs/tools/misc/google-cloud-bigtable-tool/default.nix
@@ -32,7 +32,6 @@ buildGoModule rec {
     homepage = "https://github.com/googleapis/cloud-bigtable-cbt-cli";
     license = licenses.asl20;
     maintainers = with maintainers; [ totoroot ];
-    platforms = platforms.all;
     mainProgram = "cbt";
   };
 }
