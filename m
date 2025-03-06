From: "hlad" <hladma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] errbot: missing setuptools dependency for pkg_resources
Date: Thu, 06 Mar 2025 10:57:24 +0000
Message-ID: <387562.patch.21a266b618bd@nixpkgs.nixlore.dev>
In-Reply-To: <387562@nixpkgs.nixlore.dev>
References: <387562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387562/commits/21a266b618bdcd483ccd62a2e5b1a3fdf97cfd46
X-GitHub-Login: hlad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/errbot/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/er/errbot/package.nix b/pkgs/by-name/er/errbot/package.nix
index 8ff4c4cf431a..f17bfa6abbd3 100644
--- a/pkgs/by-name/er/errbot/package.nix
+++ b/pkgs/by-name/er/errbot/package.nix
@@ -35,6 +35,7 @@ python3.pkgs.buildPythonApplication rec {
     pygments-markdown-lexer
     pyopenssl
     requests
+    setuptools
     slixmpp
     python-telegram-bot
     webtest
