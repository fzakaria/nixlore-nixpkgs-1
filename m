From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] jekyll: add anthonyroussel to maintainers
Date: Tue, 22 Oct 2024 00:12:19 +0000
Message-ID: <350376.patch.2d7d89c642e0@nixpkgs.nixlore.dev>
In-Reply-To: <350376@nixpkgs.nixlore.dev>
References: <350376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350376/commits/2d7d89c642e0f71561ce5a4df1d9061431e99a9f
X-GitHub-Login: keatonhasse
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
