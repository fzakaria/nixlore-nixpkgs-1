From: "Jacob Birkett" <jacob@birkett.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] materia-kde-theme: update to 20220823-unstable-2023-07-15
Date: Wed, 09 Jul 2025 03:59:36 +0000
Message-ID: <423691.patch.37fdcba40625@nixpkgs.nixlore.dev>
In-Reply-To: <423691@nixpkgs.nixlore.dev>
References: <423691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423691/commits/37fdcba406253c1904534f4e1efa19d96a6e2847
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest available release tag is `20220823`, but there was one more
commit added on 2023-07-15. The project doesn't get updated anymore, but
with some fiddling around with *qt5ct* or *qt6ct*, it can be made to
work.

Since the last commit was two years ago, I think it's worth setting the
version to something funny like `20220823-unstable-2023-07-15` for the
sake of sneaking in that one last commit.
---
 pkgs/by-name/ma/materia-kde-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/materia-kde-theme/package.nix b/pkgs/by-name/ma/materia-kde-theme/package.nix
index 990bc77b0762..ef71a9bdd3a7 100644
--- a/pkgs/by-name/ma/materia-kde-theme/package.nix
+++ b/pkgs/by-name/ma/materia-kde-theme/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "materia-kde-theme";
-  version = "20220714";
+  version = "20220823-unstable-2023-07-15";
 
   src = fetchFromGitHub {
     owner = "PapirusDevelopmentTeam";
     repo = "materia-kde";
-    rev = version;
-    sha256 = "sha256-/LA+H2ekxuO1RpfaPJruRGeWPVopA0rZUxU4Mh7YQ0s=";
+    rev = "6cc4c1867c78b62f01254f6e369ee71dce167a15";
+    sha256 = "sha256-tZWEVq2VYIvsQyFyMp7VVU1INbO7qikpQs4mYwghAVM=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
