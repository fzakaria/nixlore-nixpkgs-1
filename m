From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] h2: add meta.{changelog,mainProgram}
Date: Wed, 15 Nov 2023 17:21:01 +0000
Message-ID: <267706.patch.bd0e98160dd8@nixpkgs.nixlore.dev>
In-Reply-To: <267706@nixpkgs.nixlore.dev>
References: <267706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267706/commits/bd0e98160dd8b6bac9eb2c197921f2b03d6afcec
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/h2/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/h2/default.nix b/pkgs/servers/h2/default.nix
index f8135f326b38..b06d0464deab 100644
--- a/pkgs/servers/h2/default.nix
+++ b/pkgs/servers/h2/default.nix
@@ -35,9 +35,11 @@ maven.buildMavenPackage rec {
 
   meta = with lib; {
     description = "The Java SQL database";
-    homepage = "http://www.h2database.com/html/main.html";
+    homepage = "https://h2database.com/html/main.html";
+    changelog = "https://h2database.com/html/changelog.html";
     license = licenses.mpl20;
     platforms = lib.platforms.linux;
     maintainers = with maintainers; [ mahe anthonyroussel ];
+    mainProgram = "h2";
   };
 }
