From: "Jon" <16549839+gnuion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Update pkgs/by-name/ch/chart-releaser/package.nix
Date: Tue, 21 May 2024 11:51:09 +0000
Message-ID: <313376.patch.ec089ab5cf41@nixpkgs.nixlore.dev>
In-Reply-To: <313376@nixpkgs.nixlore.dev>
References: <313376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313376/commits/ec089ab5cf41a62394ef294b02e8a2f735ad49a4
X-GitHub-Login: gnuion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dawid Dziurla <dawidd0811@gmail.com>
---
 pkgs/by-name/ch/chart-releaser/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ch/chart-releaser/package.nix b/pkgs/by-name/ch/chart-releaser/package.nix
index 7a02967f6861..1f055d88c660 100644
--- a/pkgs/by-name/ch/chart-releaser/package.nix
+++ b/pkgs/by-name/ch/chart-releaser/package.nix
@@ -19,7 +19,6 @@ buildGoModule rec {
     repo = pname;
     rev = "v${version}";
     hash = "sha256-8+O9JErEB1Z/zlrWm975v5Qf0YG0lbPcjY5LlDKw8U4=";
-
   };
 
   # Don't run tests.
