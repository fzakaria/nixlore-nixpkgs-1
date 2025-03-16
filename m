From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hamrs-pro: add jhollowe as a maintainer
Date: Sun, 16 Mar 2025 20:20:34 +0000
Message-ID: <390482.patch.9856460dbda3@nixpkgs.nixlore.dev>
In-Reply-To: <390482@nixpkgs.nixlore.dev>
References: <390482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390482/commits/9856460dbda3423383bde6bf31e263591302baa8
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!
Link: https://github.com/NixOS/nixpkgs/pull/390482#discussion_r1997891507

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ha/hamrs-pro/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/hamrs-pro/package.nix b/pkgs/by-name/ha/hamrs-pro/package.nix
index 9074d15368d4..e392175bc8de 100644
--- a/pkgs/by-name/ha/hamrs-pro/package.nix
+++ b/pkgs/by-name/ha/hamrs-pro/package.nix
@@ -41,7 +41,10 @@ let
     description = "Simple, portable logger tailored for activities like Parks on the Air, Field Day, and more";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    maintainers = with lib.maintainers; [
+      ethancedwards8
+      jhollowe
+    ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
