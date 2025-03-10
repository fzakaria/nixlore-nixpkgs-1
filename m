From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/li/libtrawldb/package.nix
Date: Mon, 10 Mar 2025 09:15:36 +0000
Message-ID: <388642.patch.f14ed29c3250@nixpkgs.nixlore.dev>
In-Reply-To: <388642@nixpkgs.nixlore.dev>
References: <388642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388642/commits/f14ed29c325062e5e4f138ff77c944c74ccdc4b5
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libtrawldb/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libtrawldb/package.nix b/pkgs/by-name/li/libtrawldb/package.nix
index 0df9f6b65bf4..b0b272f32b0d 100644
--- a/pkgs/by-name/li/libtrawldb/package.nix
+++ b/pkgs/by-name/li/libtrawldb/package.nix
@@ -59,6 +59,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "C bindings for trawl";
     homepage = "https://github.com/regolith-linux/libtrawldb";
+    changelog = "https://github.com/regolith-linux/libtrawldb/releases/tag/v${version}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ sandptel ];
     mainProgram = "libtrawldb";
