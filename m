From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] git-fame: Add matthiasbeyer as maintainer
Date: Fri, 03 Jan 2025 08:27:01 +0000
Message-ID: <370535.patch.933d3d83ac1a@nixpkgs.nixlore.dev>
In-Reply-To: <370535@nixpkgs.nixlore.dev>
References: <370535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370535/commits/933d3d83ac1a11dd40b2d275c7928f3b7dda6bb4
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/version-management/git-fame/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-fame/default.nix b/pkgs/applications/version-management/git-fame/default.nix
index 08009920b61a..92ce90465b83 100644
--- a/pkgs/applications/version-management/git-fame/default.nix
+++ b/pkgs/applications/version-management/git-fame/default.nix
@@ -20,7 +20,10 @@ bundlerEnv {
     '';
     homepage = "http://oleander.io/git-fame-rb";
     license = licenses.mit;
-    maintainers = with maintainers; [ nicknovitski ];
+    maintainers = with maintainers; [
+      nicknovitski
+      matthiasbeyer
+    ];
     platforms = platforms.unix;
     mainProgram = "git-fame";
   };
