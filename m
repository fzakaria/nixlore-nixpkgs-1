From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] docker: 27.4.1 -> 27.5.0
Date: Fri, 04 Apr 2025 15:14:19 +0000
Message-ID: <396059.patch.87c5bd062e3c@nixpkgs.nixlore.dev>
In-Reply-To: <396059@nixpkgs.nixlore.dev>
References: <396059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396059/commits/87c5bd062e3cdda2512840499bbedb81d9644e4a
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit afefc3a7a23090a09c284a5d345a8c20d99406b7)
---
 pkgs/applications/virtualization/docker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 41a0b81a624a..b748bc511224 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -438,9 +438,9 @@ rec {
   };
 
   docker_27 = callPackage dockerGen rec {
-    version = "27.4.1";
+    version = "27.5.0";
     cliRev = "v${version}";
-    cliHash = "sha256-/lIp32ArtI8FGPepXnUqmkQ03YTC8SfK44+onAvHFnE=";
+    cliHash = "sha256-PbdT1CL8jSHHPV2iygTXNwoY0qcNF2XUDEAHHsM4fPM=";
     mobyRev = "v${version}";
     mobyHash = "sha256-OSkI8F8bUjsCUT/pRWWbfTq9Fno5z35hW9OnLXHrIiQ=";
     runcRev = "v1.2.3";
