From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] h2: add darwin support
Date: Wed, 15 Nov 2023 17:21:02 +0000
Message-ID: <267706.patch.08e2f9caeb1a@nixpkgs.nixlore.dev>
In-Reply-To: <267706@nixpkgs.nixlore.dev>
References: <267706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267706/commits/08e2f9caeb1a2bff4f82b0b16ccf43d64136664b
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/h2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/h2/default.nix b/pkgs/servers/h2/default.nix
index b06d0464deab..84a8b98b6dfc 100644
--- a/pkgs/servers/h2/default.nix
+++ b/pkgs/servers/h2/default.nix
@@ -38,7 +38,7 @@ maven.buildMavenPackage rec {
     homepage = "https://h2database.com/html/main.html";
     changelog = "https://h2database.com/html/changelog.html";
     license = licenses.mpl20;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     maintainers = with maintainers; [ mahe anthonyroussel ];
     mainProgram = "h2";
   };
