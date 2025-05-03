From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] jetbrains: fix format
Date: Sat, 03 May 2025 19:55:18 +0000
Message-ID: <403994.patch.72c84cbebbd3@nixpkgs.nixlore.dev>
In-Reply-To: <403994@nixpkgs.nixlore.dev>
References: <403994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403994/commits/72c84cbebbd30294a22d88526d247268216c4867
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/plugins/tests.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/plugins/tests.nix b/pkgs/applications/editors/jetbrains/plugins/tests.nix
index 28cd17f81ce3..0525031d0211 100644
--- a/pkgs/applications/editors/jetbrains/plugins/tests.nix
+++ b/pkgs/applications/editors/jetbrains/plugins/tests.nix
@@ -112,7 +112,7 @@ in
         IFS=' ' read -ra ideArray <<< "$idePaths"
         for ide in "''${ideArray[@]}"; do
           echo "processing $ide"
-          
+
           echo "> ensure normal plugin is available"
           (
             set -x
