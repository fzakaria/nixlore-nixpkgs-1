From: "zaporter" <opensource@zackporter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pithos: 1.6.0 -> 1.6.1
Date: Mon, 18 Dec 2023 15:20:20 +0000
Message-ID: <275211.patch.d84919024a10@nixpkgs.nixlore.dev>
In-Reply-To: <275211@nixpkgs.nixlore.dev>
References: <275211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275211/commits/d84919024a10c290a26abe6e106abf7ed28827ce
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 330eb2ded430e9032cdd0b8c3a3d38e1d42427a8)
---
 pkgs/applications/audio/pithos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/pithos/default.nix b/pkgs/applications/audio/pithos/default.nix
index ed861f12468b..6de3da92db8a 100644
--- a/pkgs/applications/audio/pithos/default.nix
+++ b/pkgs/applications/audio/pithos/default.nix
@@ -4,13 +4,13 @@
 
 pythonPackages.buildPythonApplication rec {
   pname = "pithos";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = pname;
     repo  = pname;
     rev = version;
-    hash = "sha256-cFmsdQXfGxgpKe32dw1lgoANU9Drhu5Mecyz37BVP4g=";
+    hash = "sha256-GPDbFlwiGT/B2paX33d3mUCV77q+fPM0LMaKFsQQjjQ=";
   };
 
   format = "other";
