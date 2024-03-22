From: "Nikolay Petrov" <sungon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] another hash fix
Date: Fri, 22 Mar 2024 23:58:32 +0000
Message-ID: <298208.patch.805b27c8ac88@nixpkgs.nixlore.dev>
In-Reply-To: <298208@nixpkgs.nixlore.dev>
References: <298208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298208/commits/805b27c8ac88614198984b4a75f636faaa9fac79
X-GitHub-Login: ingon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zitadel/console.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zi/zitadel/console.nix b/pkgs/by-name/zi/zitadel/console.nix
index 163ed7aded29..ffef4ca1d4e5 100644
--- a/pkgs/by-name/zi/zitadel/console.nix
+++ b/pkgs/by-name/zi/zitadel/console.nix
@@ -23,7 +23,7 @@ let
     workDir = "console";
     bufArgs = "../proto --include-imports --include-wkt";
     outputPath = "src/app/proto";
-    hash = "sha256-h/5K6PvEFyjzS5p7SfuDIk91TkN1iPc+iXor8T/QSeE=";
+    hash = "sha256-BBXFt4f2SQphr106sQ0eEL4Z2ooAI8fxXhu2rKqhjb4=";
   };
 in
 mkYarnPackage rec {
