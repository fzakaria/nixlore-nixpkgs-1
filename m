From: "Ihar Hrachyshka" <ihrachys@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] maintainers: add booxter
Date: Sun, 22 Sep 2024 04:44:57 +0000
Message-ID: <343648.patch.9f7fc2bdd7bc@nixpkgs.nixlore.dev>
In-Reply-To: <343648@nixpkgs.nixlore.dev>
References: <343648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343648/commits/9f7fc2bdd7bc19a2ded3030a7e03913d422460d9
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, add booxter to maintainers for podman-desktop.
---
 maintainers/maintainer-list.nix                             | 6 ++++++
 pkgs/applications/virtualization/podman-desktop/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a2a689a9f61b..4332090c66f3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2952,6 +2952,12 @@
     githubId = 68566724;
     name = "bootstrap-prime";
   };
+  booxter = {
+    email = "ihar.hrachyshka@gmail.com";
+    github = "booxter";
+    githubId = 90200;
+    name = "Ihar Hrachyshka";
+  };
   boozedog = {
     email = "code@booze.dog";
     github = "boozedog";
diff --git a/pkgs/applications/virtualization/podman-desktop/default.nix b/pkgs/applications/virtualization/podman-desktop/default.nix
index 8488c7e02749..964a485845c4 100644
--- a/pkgs/applications/virtualization/podman-desktop/default.nix
+++ b/pkgs/applications/virtualization/podman-desktop/default.nix
@@ -117,7 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://podman-desktop.io";
     changelog = "https://github.com/containers/podman-desktop/releases/tag/v${version}";
     license = licenses.asl20;
-    maintainers = with maintainers; [ panda2134 ];
+    maintainers = with maintainers; [ booxter panda2134 ];
     inherit (electron.meta) platforms;
     mainProgram = "podman-desktop";
   };
