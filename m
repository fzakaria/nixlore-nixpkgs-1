From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cucumber: add anthonyroussel to maintainers
Date: Tue, 24 Oct 2023 18:43:35 +0000
Message-ID: <263207.patch.43d59aa9d33e@nixpkgs.nixlore.dev>
In-Reply-To: <263207@nixpkgs.nixlore.dev>
References: <263207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263207/commits/43d59aa9d33eb8554cb2d6d3a1f5a0e614fd928e
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/cucumber/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/cucumber/default.nix b/pkgs/development/tools/cucumber/default.nix
index 23bd9ea44418..f7268f7026f8 100644
--- a/pkgs/development/tools/cucumber/default.nix
+++ b/pkgs/development/tools/cucumber/default.nix
@@ -12,7 +12,7 @@ bundlerApp {
     homepage = "https://cucumber.io/";
     changelog = "https://github.com/cucumber/cucumber-ruby/blob/main/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = with maintainers; [ manveru nicknovitski ];
+    maintainers = with maintainers; [ manveru nicknovitski anthonyroussel ];
     platforms = platforms.unix;
   };
 }
