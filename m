From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] homepage-dashboard: add changelog to meta
Date: Mon, 11 Mar 2024 08:30:38 +0000
Message-ID: <294926.patch.591bb1162158@nixpkgs.nixlore.dev>
In-Reply-To: <294926@nixpkgs.nixlore.dev>
References: <294926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294926/commits/591bb1162158d27b6a8e32f0c020127ace92b211
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/homepage-dashboard/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/homepage-dashboard/default.nix b/pkgs/servers/homepage-dashboard/default.nix
index 98166ea2d807..e5798f34308a 100644
--- a/pkgs/servers/homepage-dashboard/default.nix
+++ b/pkgs/servers/homepage-dashboard/default.nix
@@ -95,6 +95,7 @@ buildNpmPackage rec {
 
   meta = {
     description = "A highly customisable dashboard with Docker and service API integrations.";
+    changelog = "https://github.com/gethomepage/homepage/releases/tag/v${version}";
     mainProgram = "homepage";
     homepage = "https://gethomepage.dev";
     license = lib.licenses.gpl3;
