From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Update pkgs/by-name/am/amp-cli/package.nix
Date: Fri, 04 Jul 2025 08:36:50 +0000
Message-ID: <422339.patch.b2a09d1a21e7@nixpkgs.nixlore.dev>
In-Reply-To: <422339@nixpkgs.nixlore.dev>
References: <422339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422339/commits/b2a09d1a21e78539f346599ea65c79c09dcfe602
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amp-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
index 78eb2466fcad..ab67dd65dd3e 100644
--- a/pkgs/by-name/am/amp-cli/package.nix
+++ b/pkgs/by-name/am/amp-cli/package.nix
@@ -36,6 +36,6 @@ writeShellApplication {
       owickstrom
       ghuntley
     ];
-    mainProgram = "amp-cli";
+    mainProgram = "amp";
   };
 }
