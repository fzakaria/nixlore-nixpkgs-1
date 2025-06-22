From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] octoprint: 1.11.1 -> 1.11.2
Date: Sun, 22 Jun 2025 15:43:19 +0000
Message-ID: <419024.patch.303e130ca5f4@nixpkgs.nixlore.dev>
In-Reply-To: <419024@nixpkgs.nixlore.dev>
References: <419024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419024/commits/303e130ca5f4171962544080599bfeead21dc62b
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes CVE-2025-48067 and CVE-2025-48879

See https://github.com/OctoPrint/OctoPrint/releases/tag/1.11.2

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
(cherry picked from commit a118ef8018c109c351f44e22f7188c8ab451fe06)
---
 pkgs/by-name/oc/octoprint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/package.nix b/pkgs/by-name/oc/octoprint/package.nix
index 182f7382702f..d6d4112bdfbe 100644
--- a/pkgs/by-name/oc/octoprint/package.nix
+++ b/pkgs/by-name/oc/octoprint/package.nix
@@ -73,13 +73,13 @@ let
       (self: super: {
         octoprint = self.buildPythonPackage rec {
           pname = "OctoPrint";
-          version = "1.11.1";
+          version = "1.11.2";
 
           src = fetchFromGitHub {
             owner = "OctoPrint";
             repo = "OctoPrint";
             rev = version;
-            hash = "sha256-eH5AWeER2spiWgtRM5zMp40OakpM5TMXO07WjdY7gNU=";
+            hash = "sha256-D6lIEa7ee44DWavMLaXIo7RsKwaMneYqOBQk626pI20=";
           };
 
           propagatedBuildInputs =
