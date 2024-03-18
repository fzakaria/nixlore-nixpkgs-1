From: "Salar Rahmanian" <softinio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plausible: remove softinio as maintainer
Date: Mon, 18 Mar 2024 04:27:44 +0000
Message-ID: <296817.patch.c207b31e56a3@nixpkgs.nixlore.dev>
In-Reply-To: <296817@nixpkgs.nixlore.dev>
References: <296817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296817/commits/c207b31e56a3fd6159f2b061689ad36f619154a8
X-GitHub-Login: softinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/plausible/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
index e933877a53ab..bac0758984c5 100644
--- a/pkgs/servers/web-apps/plausible/default.nix
+++ b/pkgs/servers/web-apps/plausible/default.nix
@@ -88,7 +88,7 @@ beamPackages.mixRelease {
     homepage = "https://plausible.io/";
     changelog = "https://github.com/plausible/analytics/blob/${src.rev}/CHANGELOG.md";
     description = " Simple, open-source, lightweight (< 1 KB) and privacy-friendly web analytics alternative to Google Analytics";
-    maintainers = with maintainers; [ softinio ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.unix;
   };
 }
