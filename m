From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discourse: patch shebang of share/discourse/bin/dev
Date: Sat, 12 Dec 2026 12:17:26 +0000
Message-ID: <601307.patch.c17485667b60@nixpkgs.nixlore.dev>
In-Reply-To: <601307@nixpkgs.nixlore.dev>
References: <601307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601307/commits/c17485667b605914f1c9ca799fd030ee2659be06
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/discourse/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index af6a5aa276ab..32811dcf9066 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -490,6 +490,7 @@ let
 
     buildInputs = [
       bashNonInteractive
+      nodejs-slim_22
       rubyEnv
       rubyEnv.wrappedRuby
       rubyEnv.bundler
