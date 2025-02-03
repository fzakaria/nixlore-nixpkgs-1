From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libjaylink: Use tag parameter instead of rev
Date: Mon, 03 Feb 2025 22:11:42 +0000
Message-ID: <379195.patch.961e14d4bf45@nixpkgs.nixlore.dev>
In-Reply-To: <379195@nixpkgs.nixlore.dev>
References: <379195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379195/commits/961e14d4bf45e2ec2aeeb66708233bfa9f12e793
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version tags are used. So switch to the tag parameter.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/li/libjaylink/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libjaylink/package.nix b/pkgs/by-name/li/libjaylink/package.nix
index 9c059f067e9c..59f821dff7dd 100644
--- a/pkgs/by-name/li/libjaylink/package.nix
+++ b/pkgs/by-name/li/libjaylink/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     domain = "gitlab.zapb.de";
     owner = "libjaylink";
     repo = "libjaylink";
-    rev = version;
+    tag = version;
     hash = "sha256-odJDE1A0WZ9vBXPxaUdthjTgmbmbdHjbyY1PkaM4+vI=";
   };
 
