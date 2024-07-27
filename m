From: "PPHyperion" <38666687+PPHyperion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] osu-lazer: 2024.726.0 -> 2024.727.0
Date: Sat, 27 Jul 2024 17:34:20 +0000
Message-ID: <330467.patch.a0ffb41a103b@nixpkgs.nixlore.dev>
In-Reply-To: <330467@nixpkgs.nixlore.dev>
References: <330467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330467/commits/a0ffb41a103b0a77cf0006bc75f6bebb9234004d
X-GitHub-Login: PPHyperion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/osu-lazer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/osu-lazer/default.nix b/pkgs/games/osu-lazer/default.nix
index 392836f9cfa8..831cb35bea64 100644
--- a/pkgs/games/osu-lazer/default.nix
+++ b/pkgs/games/osu-lazer/default.nix
@@ -17,13 +17,13 @@
 
 buildDotnetModule rec {
   pname = "osu-lazer";
-  version = "2024.726.0";
+  version = "2024.727.0";
 
   src = fetchFromGitHub {
     owner = "ppy";
     repo = "osu";
     rev = version;
-    hash = "sha256-SakrmL8Cx+r2C1cNV0ZARwsdC2D8saO1TibDJbAyzxI=";
+    hash = "sha256-pw1UkP3VktQ2xFTBOcFAOGQuAOF+uGiU7rZsxKBQ10w=";
   };
 
   projectFile = "osu.Desktop/osu.Desktop.csproj";
