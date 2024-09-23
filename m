From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strawberry-qt6: 1.1.3 -> 1.2.1
Date: Mon, 23 Sep 2024 10:46:12 +0000
Message-ID: <343933.patch.71dcc60ff9cc@nixpkgs.nixlore.dev>
In-Reply-To: <343933@nixpkgs.nixlore.dev>
References: <343933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343933/commits/71dcc60ff9cc694f5cd67326d5187c73adb35059
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/strawberry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/strawberry/default.nix b/pkgs/applications/audio/strawberry/default.nix
index 58ac8f60ff1c..1c41e84c87ee 100644
--- a/pkgs/applications/audio/strawberry/default.nix
+++ b/pkgs/applications/audio/strawberry/default.nix
@@ -44,13 +44,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "strawberry";
-  version = "1.1.3";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "jonaski";
     repo = pname;
     rev = version;
-    hash = "sha256-yca1BJWhSUVamqSKfvEzU3xbzdR+kwfSs0pyS08oUR0=";
+    hash = "sha256-Ka6dl+WSOxBzwoZZ/ApAXgHXglD+d4ChCWmmm2m8ROQ=";
     fetchSubmodules = true;
   };
 
