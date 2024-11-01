From: "RedEtherbloom" <etherbloom+github@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_git-sync:_unstable-2022-03-20_=E2=86=92_unstable-20?= =?utf-8?q?24-02-15_(#352760)?=
Date: Fri, 01 Nov 2024 03:24:39 +0000
Message-ID: <352779.patch.9d9d717c3c35@nixpkgs.nixlore.dev>
In-Reply-To: <352779@nixpkgs.nixlore.dev>
References: <352779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352779/commits/9d9d717c3c35b53e05fe3056a629e36dc1f7afea
X-GitHub-Login: RedEtherbloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git-sync/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/git-sync/default.nix b/pkgs/applications/version-management/git-sync/default.nix
index 01ac29cf8c56..1534cfb81c1e 100644
--- a/pkgs/applications/version-management/git-sync/default.nix
+++ b/pkgs/applications/version-management/git-sync/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "git-sync";
-  version = "unstable-2022-03-20";
+  version = "0-unstable-2024-02-15";
 
   src = fetchFromGitHub {
     owner = "simonthum";
     repo = "git-sync";
-    rev = "8466b77a38b3d5e8b4ed9e3cb1b635e475eeb415";
-    sha256 = "sha256-8rCwpmHV6wgFCLzPJOKzwN5mG8uD5KIlGFwcgQD+SK4=";
+    rev = "493b0155fb974b477b6ea623d6e41e13ddad8500";
+    hash = "sha256-hsq+kpB+akjbFKBeHMsP8ibrtygEG2Yf2QW9vFFIano=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
