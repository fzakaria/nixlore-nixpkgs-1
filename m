From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/tools/misc/google-cloud-bigtable-tool/default.nix
Date: Sun, 15 Oct 2023 19:04:27 +0000
Message-ID: <261259.patch.726b85ff99fc@nixpkgs.nixlore.dev>
In-Reply-To: <261259@nixpkgs.nixlore.dev>
References: <261259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261259/commits/726b85ff99fc37b6d06a533f2d679ab974c6415e
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove unnecessary statement.

Co-authored-by: Janik <80165193+Janik-Haag@users.noreply.github.com>
---
 pkgs/tools/misc/google-cloud-bigtable-tool/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/misc/google-cloud-bigtable-tool/default.nix b/pkgs/tools/misc/google-cloud-bigtable-tool/default.nix
index 6bcc11a43f5f..80701dfae431 100644
--- a/pkgs/tools/misc/google-cloud-bigtable-tool/default.nix
+++ b/pkgs/tools/misc/google-cloud-bigtable-tool/default.nix
@@ -14,8 +14,6 @@ buildGoModule rec {
     hash = "sha256-N5nbWMj7kLIdRiwBUWFz4Rat88Wx01i3hceMxAvSjaA=";
   };
 
-  subPackages = [ "." ];
-
   vendorHash = "sha256-kwvEfvHs6XF84bB3Ss1307OjId0nh/0Imih1fRFdY0M=";
 
   preCheck = ''
