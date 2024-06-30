From: =?utf-8?q?Jo=C3=A9_Dupuis?= <joe@dupuis.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ruby_3_3: 3.3.2 -> 3.3.3
Date: Sun, 30 Jun 2024 00:53:23 +0000
Message-ID: <323499.patch.1edcc1d23f2e@nixpkgs.nixlore.dev>
In-Reply-To: <323499@nixpkgs.nixlore.dev>
References: <323499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323499/commits/1edcc1d23f2e77233b0396dd1bb549855ea14edb
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ruby/ruby/releases/tag/v3_3_3

Release Notes: https://www.ruby-lang.org/en/news/2024/06/12/ruby-3-3-3-released/

(cherry picked from commit aa86df04519693f7c8778b954900719304ed433a)
---
 pkgs/development/interpreters/ruby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 6d7618dfb394..b9a1610981dd 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -307,8 +307,8 @@ in {
   };
 
   ruby_3_3 = generic {
-    version = rubyVersion "3" "3" "2" "";
-    hash = "sha256-O+HRAOvyoM5gws2NIs2dtNZLPgShlDvixP97Ug8ry1s=";
+    version = rubyVersion "3" "3" "3" "";
+    hash = "sha256-g8BbIXfunDNbYxspuMB3tHcBZtAvpSfzqfakDRPzzOI=";
     cargoHash = "sha256-GeelTMRFIyvz1QS2L+Q3KAnyQy7jc0ejhx3TdEFVEbk=";
   };
 
