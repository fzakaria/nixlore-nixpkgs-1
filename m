From: "Ming-Chuan" <ming@culpring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] streamcontroller: fix 1.5.0-beta.7 hash
Date: Mon, 25 Nov 2024 06:50:12 +0000
Message-ID: <358898.patch.b68e288916a2@nixpkgs.nixlore.dev>
In-Reply-To: <358898@nixpkgs.nixlore.dev>
References: <358898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358898/commits/b68e288916a27f462a57dfdbb09fbdffaace9111
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously we packaged 1.5.0-beta.7 prematurely when it's still in
"prerelease" state. Upstream later updated the git tag to point to
a different commit.

(cherry picked from commit e003a0502da93a2dcd12857551efdfcb350540d6)
---
 pkgs/by-name/st/streamcontroller/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/streamcontroller/package.nix b/pkgs/by-name/st/streamcontroller/package.nix
index 71e2a2ee65d1..619e270e7d49 100644
--- a/pkgs/by-name/st/streamcontroller/package.nix
+++ b/pkgs/by-name/st/streamcontroller/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     repo = "StreamController";
     owner = "StreamController";
     rev = version;
-    hash = "sha256-UBcsA9pAo7fONhk4vYXQU4EgSVKm1D7/7nvL9BaNIgo=";
+    hash = "sha256-w2ElVus0dgA375lv58q3H8ZmQ+8iBxC4vxtJSlKssoM=";
   };
 
   # The installation method documented upstream
