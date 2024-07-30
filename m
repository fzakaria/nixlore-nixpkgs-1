From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] CODEOWNERS: add RossComputerGuy for Zig
Date: Tue, 30 Jul 2024 04:39:15 +0000
Message-ID: <331011.patch.bccdfa1a5930@nixpkgs.nixlore.dev>
In-Reply-To: <331011@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011/commits/bccdfa1a5930fc430b40230fd5076b5223dec2b7
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 8547d650348a..1cb4d06cb1a7 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -395,8 +395,8 @@ pkgs/by-name/fo/forgejo/                @adamcstephens @bendlas @emilylange
 /pkgs/development/ocaml-modules     @ulrikstrid
 
 # Zig
-/pkgs/development/compilers/zig @figsoda
-/doc/hooks/zig.section.md       @figsoda
+/pkgs/development/compilers/zig @figsoda @RossComputerGuy
+/doc/hooks/zig.section.md       @figsoda @RossComputerGuy
 
 # Buildbot
 nixos/modules/services/continuous-integration/buildbot @Mic92 @zowoq
