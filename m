From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jekyll: add anthonyroussel to maintainers
Date: Sun, 27 Oct 2024 18:46:08 +0000
Message-ID: <351729.patch.b79631f92916@nixpkgs.nixlore.dev>
In-Reply-To: <351729@nixpkgs.nixlore.dev>
References: <351729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351729/commits/b79631f92916fd0d4f108dc3732af465a1edd580
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/jekyll/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/jekyll/default.nix b/pkgs/applications/misc/jekyll/default.nix
index b346c38ccdfe..45d48bc23ae7 100644
--- a/pkgs/applications/misc/jekyll/default.nix
+++ b/pkgs/applications/misc/jekyll/default.nix
@@ -54,7 +54,7 @@ bundlerApp {
     homepage = "https://jekyllrb.com/";
     changelog = "https://jekyllrb.com/news/releases/";
     license = licenses.mit;
-    maintainers = [ ];
+    maintainers = [ maintainers.anthonyroussel ];
     platforms = platforms.unix;
     mainProgram = "jekyll";
   };
