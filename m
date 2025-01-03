From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] git-annex-metadata-gui: Add matthiasbeyer as maintainer
Date: Fri, 03 Jan 2025 08:26:58 +0000
Message-ID: <370535.patch.947554cb46e1@nixpkgs.nixlore.dev>
In-Reply-To: <370535@nixpkgs.nixlore.dev>
References: <370535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370535/commits/947554cb46e1bbe1e2b80f8c5eabcc9fc602b862
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../version-management/git-annex-metadata-gui/default.nix    | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-annex-metadata-gui/default.nix b/pkgs/applications/version-management/git-annex-metadata-gui/default.nix
index 3622bf842a3c..08f8e17eae1f 100644
--- a/pkgs/applications/version-management/git-annex-metadata-gui/default.nix
+++ b/pkgs/applications/version-management/git-annex-metadata-gui/default.nix
@@ -37,7 +37,10 @@ buildPythonApplication rec {
     homepage = "https://github.com/alpernebbi/git-annex-metadata-gui";
     description = "Graphical interface for git-annex metadata commands";
     mainProgram = "git-annex-metadata-gui";
-    maintainers = with maintainers; [ dotlambda ];
+    maintainers = with maintainers; [
+      dotlambda
+      matthiasbeyer
+    ];
     license = licenses.gpl3Plus;
     platforms = with platforms; linux;
   };
