From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ags: add johnrtitor as maintainer
Date: Tue, 07 May 2024 11:05:00 +0000
Message-ID: <309806.patch.fd152d9f30bc@nixpkgs.nixlore.dev>
In-Reply-To: <309806@nixpkgs.nixlore.dev>
References: <309806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309806/commits/fd152d9f30bcab2f6b0e13016bc39dc89e64acf6
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/ags/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ag/ags/package.nix b/pkgs/by-name/ag/ags/package.nix
index 9f0e7a36a24c..73c7acd83dee 100644
--- a/pkgs/by-name/ag/ags/package.nix
+++ b/pkgs/by-name/ag/ags/package.nix
@@ -70,7 +70,7 @@ buildNpmPackage rec {
     homepage = "https://github.com/Aylur/ags";
     description = "A EWW-inspired widget system as a GJS library";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ foo-dogsquared ];
+    maintainers = with maintainers; [ foo-dogsquared johnrtitor ];
     mainProgram = "ags";
     platforms = platforms.linux;
   };
