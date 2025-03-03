From: "Albert Ilagan" <me@albertilagan.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] heimdall-proxy: fix mainProgram
Date: Mon, 03 Mar 2025 13:11:12 +0000
Message-ID: <386724.patch.daadaaca8e12@nixpkgs.nixlore.dev>
In-Reply-To: <386724@nixpkgs.nixlore.dev>
References: <386724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386724/commits/daadaaca8e12692c20ed39b60e9e3f59008edf54
X-GitHub-Login: albertilagan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heimdall-proxy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/heimdall-proxy/package.nix b/pkgs/by-name/he/heimdall-proxy/package.nix
index d099bfe3c2e6..9a8260e6ea94 100644
--- a/pkgs/by-name/he/heimdall-proxy/package.nix
+++ b/pkgs/by-name/he/heimdall-proxy/package.nix
@@ -38,6 +38,6 @@ buildGo124Module {
     homepage = "https://dadrus.github.io/heimdall";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ albertilagan ];
-    mainProgram = "heimdall-proxy";
+    mainProgram = "heimdall";
   };
 }
