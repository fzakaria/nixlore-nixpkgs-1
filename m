From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] drop-icon-theme-cache.sh: add to *Phases with appendToVar
Date: Fri, 10 Jan 2025 15:45:59 +0000
Message-ID: <372688.patch.970519e15ecc@nixpkgs.nixlore.dev>
In-Reply-To: <372688@nixpkgs.nixlore.dev>
References: <372688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372688/commits/970519e15eccea90b6fc352618d6827f61086325
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fd54a5636e57a4f498a006ef7a482c2415df14f3)
---
 pkgs/development/libraries/gtk/hooks/drop-icon-theme-cache.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gtk/hooks/drop-icon-theme-cache.sh b/pkgs/development/libraries/gtk/hooks/drop-icon-theme-cache.sh
index f28a856c4f50..0762285843eb 100644
--- a/pkgs/development/libraries/gtk/hooks/drop-icon-theme-cache.sh
+++ b/pkgs/development/libraries/gtk/hooks/drop-icon-theme-cache.sh
@@ -16,4 +16,4 @@ dropIconThemeCache() {
     fi
 }
 
-preFixupPhases="${preFixupPhases-} dropIconThemeCache"
+appendToVar preFixupPhases dropIconThemeCache
