From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cgiserver.meta.mainProgram: init
Date: Wed, 17 Jan 2024 15:36:56 +0000
Message-ID: <281574.patch.a94a262a5428@nixpkgs.nixlore.dev>
In-Reply-To: <281574@nixpkgs.nixlore.dev>
References: <281574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281574/commits/a94a262a5428df1b3469fe6d4e919b39c5569d45
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8ef536f3c9a2021ceb42585046c387efae46efdb)
---
 pkgs/servers/http/cgiserver/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/http/cgiserver/default.nix b/pkgs/servers/http/cgiserver/default.nix
index 59092d51ad37..f68216eb9348 100644
--- a/pkgs/servers/http/cgiserver/default.nix
+++ b/pkgs/servers/http/cgiserver/default.nix
@@ -15,6 +15,7 @@ buildGoModule rec {
   meta = with lib; {
     homepage = "https://src.anomalous.eu/cgiserver/about/";
     description = "Lightweight web server for sandboxing CGI applications";
+    mainProgram = "cgiserver";
     maintainers = with maintainers; [ qyliss ];
     license = licenses.osl3;
   };
