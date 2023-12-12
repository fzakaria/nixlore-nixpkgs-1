From: "ardishco" <109692107+ardishco-the-great@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vinegar: 1.5.8 -> 1.5.9
Date: Tue, 12 Dec 2023 15:05:15 +0000
Message-ID: <273770.patch.a06043c0acf7@nixpkgs.nixlore.dev>
In-Reply-To: <273770@nixpkgs.nixlore.dev>
References: <273770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273770/commits/a06043c0acf7bc528fbea59177ba392b2c2a9cb8
X-GitHub-Login: ardishko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates all the required hashes and package version to match the latest version of vinegar (which at the time of writing is 1.5.9).
---
 pkgs/by-name/vi/vinegar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
index 6fe0035dab6b..ddfe5e9e6f5e 100644
--- a/pkgs/by-name/vi/vinegar/package.nix
+++ b/pkgs/by-name/vi/vinegar/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule rec {
   pname = "vinegar";
-  version = "1.5.8";
+  version = "1.5.9";
 
   src = fetchFromGitHub {
     owner = "vinegarhq";
     repo = "vinegar";
     rev = "v${version}";
-    hash = "sha256-1KDcc9Hms1hQgpvf/49zFJ85kDUsieNcoOTYaZWV+S0=";
+    hash = "sha256-cLzQnNmQYyAIdTGygk/CNU/mxGgcgoFTg5G/0DNwpz4=";
   };
 
-  vendorHash = "sha256-UJLwSOJ4vZt3kquKllm5OMfFheZtAG5gLSA20313PpA=";
+  vendorHash = "sha256-DZI4APnrldnwOmLZ9ucFBGQDxzPXTIi44eLu74WrSBI=";
 
   nativeBuildInputs = [ pkg-config makeBinaryWrapper ];
   buildInputs = [ libGL libxkbcommon xorg.libX11 xorg.libXcursor xorg.libXfixes wine ];
