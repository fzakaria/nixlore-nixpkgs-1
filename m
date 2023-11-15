From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] h2: add anthonyroussel to maintainers
Date: Wed, 15 Nov 2023 17:21:00 +0000
Message-ID: <267706.patch.978161f76e61@nixpkgs.nixlore.dev>
In-Reply-To: <267706@nixpkgs.nixlore.dev>
References: <267706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267706/commits/978161f76e61d44db6a18ef2b10bbf19aa3a0277
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/h2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/h2/default.nix b/pkgs/servers/h2/default.nix
index ab8249d7f28c..f8135f326b38 100644
--- a/pkgs/servers/h2/default.nix
+++ b/pkgs/servers/h2/default.nix
@@ -38,6 +38,6 @@ maven.buildMavenPackage rec {
     homepage = "http://www.h2database.com/html/main.html";
     license = licenses.mpl20;
     platforms = lib.platforms.linux;
-    maintainers = with maintainers; [ mahe ];
+    maintainers = with maintainers; [ mahe anthonyroussel ];
   };
 }
