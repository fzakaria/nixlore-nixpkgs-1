From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cucumber: add meta.changelog
Date: Tue, 24 Oct 2023 18:43:34 +0000
Message-ID: <263207.patch.5417438e6ec2@nixpkgs.nixlore.dev>
In-Reply-To: <263207@nixpkgs.nixlore.dev>
References: <263207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263207/commits/5417438e6ec24daf8e4c0e1c403412981d113317
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/cucumber/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/cucumber/default.nix b/pkgs/development/tools/cucumber/default.nix
index d13d5030b12c..23bd9ea44418 100644
--- a/pkgs/development/tools/cucumber/default.nix
+++ b/pkgs/development/tools/cucumber/default.nix
@@ -10,6 +10,7 @@ bundlerApp {
   meta = with lib; {
     description = "A tool for executable specifications";
     homepage = "https://cucumber.io/";
+    changelog = "https://github.com/cucumber/cucumber-ruby/blob/main/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ manveru nicknovitski ];
     platforms = platforms.unix;
