From: "Anuragh K.P" <36616831+kpanuragh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Update pkgs/top-level/all-packages.nix
Date: Mon, 18 Nov 2024 17:48:36 +0000
Message-ID: <357035.patch.b75af08b9908@nixpkgs.nixlore.dev>
In-Reply-To: <357035@nixpkgs.nixlore.dev>
References: <357035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357035/commits/b75af08b9908488c008c778932770f4ce48c1548
X-GitHub-Login: kpanuragh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: aucub <78630225+aucub@users.noreply.github.com>
---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67f67935e2c0..f6a847b642dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19241,5 +19241,4 @@ with pkgs;
   tree-from-tags = callPackage ../by-name/tr/tree-from-tags/package.nix {
     ruby = ruby_3_1;
   };
-  sublist3r = callPackage ../tools/security/sublist3r { };
 }
