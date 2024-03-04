From: "koalp" <koalp@alpaga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cloudcompare: set mainProgram to CloudCompare
Date: Mon, 04 Mar 2024 16:35:17 +0000
Message-ID: <293291.patch.c17ac8ab77c4@nixpkgs.nixlore.dev>
In-Reply-To: <293291@nixpkgs.nixlore.dev>
References: <293291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293291/commits/c17ac8ab77c4b13898044eafc46d4085805d3ff9
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/cloudcompare/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/graphics/cloudcompare/default.nix b/pkgs/applications/graphics/cloudcompare/default.nix
index 0dbfac4821c6..f8532a03a8e1 100644
--- a/pkgs/applications/graphics/cloudcompare/default.nix
+++ b/pkgs/applications/graphics/cloudcompare/default.nix
@@ -143,6 +143,7 @@ mkDerivation rec {
     homepage = "https://cloudcompare.org";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ nh2 ];
+    mainProgram = "CloudCompare";
     platforms = with platforms; linux; # only tested here; might work on others
   };
 }
