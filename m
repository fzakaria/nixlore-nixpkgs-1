From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akkoma: provide changelog
Date: Fri, 14 Mar 2025 13:39:16 +0000
Message-ID: <389823.patch.87605312c52c@nixpkgs.nixlore.dev>
In-Reply-To: <389823@nixpkgs.nixlore.dev>
References: <389823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389823/commits/87605312c52c09dc53a67a3c3d15f543614db85c
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/akkoma/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
index fbc2ea15d890..c2d6995049e0 100644
--- a/pkgs/servers/akkoma/default.nix
+++ b/pkgs/servers/akkoma/default.nix
@@ -77,6 +77,7 @@ beamPackages.mixRelease rec {
   meta = {
     description = "ActivityPub microblogging server";
     homepage = "https://akkoma.social";
+    changelog = "https://akkoma.dev/AkkomaGang/akkoma/releases/tag/v${version}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ mvs ];
     platforms = lib.platforms.unix;
