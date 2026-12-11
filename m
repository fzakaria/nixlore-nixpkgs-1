From: "Talles Coelho" <talles.hoc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slack: add tallesCoelho as maintainer
Date: Fri, 11 Dec 2026 21:18:18 +0000
Message-ID: <601028.patch.92988c98c1e1@nixpkgs.nixlore.dev>
In-Reply-To: <601028@nixpkgs.nixlore.dev>
References: <601028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601028/commits/92988c98c1e1a70a9d17b7b0aeba01003131d8e4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a5b671516e91861bfb4a97d4267e0c7be490c823)
---
 pkgs/by-name/sl/slack/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sl/slack/package.nix b/pkgs/by-name/sl/slack/package.nix
index bdd7cad8659e..85522c8b60df 100644
--- a/pkgs/by-name/sl/slack/package.nix
+++ b/pkgs/by-name/sl/slack/package.nix
@@ -24,6 +24,7 @@ let
     maintainers = with lib.maintainers; [
       mmahut
       prince213
+      tallesCoelho
     ];
     platforms = [
       "x86_64-linux"
