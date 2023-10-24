From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cucumber: add meta.mainProgram
Date: Tue, 24 Oct 2023 18:43:37 +0000
Message-ID: <263207.patch.5a49715fe680@nixpkgs.nixlore.dev>
In-Reply-To: <263207@nixpkgs.nixlore.dev>
References: <263207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263207/commits/5a49715fe680e51b8b6fc5b6bef84e2408cd5d44
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/cucumber/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/cucumber/default.nix b/pkgs/development/tools/cucumber/default.nix
index f7268f7026f8..a7da4ab7d046 100644
--- a/pkgs/development/tools/cucumber/default.nix
+++ b/pkgs/development/tools/cucumber/default.nix
@@ -12,6 +12,7 @@ bundlerApp {
     homepage = "https://cucumber.io/";
     changelog = "https://github.com/cucumber/cucumber-ruby/blob/main/CHANGELOG.md";
     license = licenses.mit;
+    mainProgram = "cucumber";
     maintainers = with maintainers; [ manveru nicknovitski anthonyroussel ];
     platforms = platforms.unix;
   };
