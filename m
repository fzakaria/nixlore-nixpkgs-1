From: "Luke Worth" <luke.worth@bellroy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] chore(chromium-bin): add more metadata
Date: Fri, 05 Jul 2024 01:09:48 +0000
Message-ID: <324701.patch.b8451aa02c87@nixpkgs.nixlore.dev>
In-Reply-To: <324701@nixpkgs.nixlore.dev>
References: <324701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324701/commits/b8451aa02c87471ac93de17f106d10d6dd190a81
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/browsers/chromium-bin/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium-bin/default.nix b/pkgs/applications/networking/browsers/chromium-bin/default.nix
index 5450fcfbae59..dd03ace5b213 100644
--- a/pkgs/applications/networking/browsers/chromium-bin/default.nix
+++ b/pkgs/applications/networking/browsers/chromium-bin/default.nix
@@ -40,7 +40,9 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    description = "An open source web browser from Google";
+    description = "An open source web browser from Google (binary release)";
+    downloadPage = "https://commondatastorage.googleapis.com/chromium-browser-snapshots/index.html";
+    homepage = "https://www.chromium.org/Home/";
     license = lib.licenses.bsd3;
     platforms = builtins.attrNames specs;
     mainProgram = pname;
