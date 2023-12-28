From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lighttpd.meta.mainProgram: init
Date: Thu, 28 Dec 2023 14:02:27 +0000
Message-ID: <277333.patch.00751afc06e7@nixpkgs.nixlore.dev>
In-Reply-To: <277333@nixpkgs.nixlore.dev>
References: <277333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277333/commits/00751afc06e78c8aae388a425e947aa71fb116fd
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 32fdee50cb7598bb42ecca198be1f2a9dd864d07)
---
 pkgs/servers/http/lighttpd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/http/lighttpd/default.nix b/pkgs/servers/http/lighttpd/default.nix
index 7a5d6f5e556d..7f457108f8e6 100644
--- a/pkgs/servers/http/lighttpd/default.nix
+++ b/pkgs/servers/http/lighttpd/default.nix
@@ -77,5 +77,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.bsd3;
     platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ bjornfor brecht ];
+    mainProgram = "lighttpd";
   };
 }
