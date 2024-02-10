From: "Meliketoaste" <emilnord77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] renamed outdated option
Date: Sat, 10 Feb 2024 18:41:35 +0000
Message-ID: <287838.patch.5a7612634072@nixpkgs.nixlore.dev>
In-Reply-To: <287838@nixpkgs.nixlore.dev>
References: <287838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287838/commits/5a76126340721bd6665b51898bb6d9b8f3e25530
X-GitHub-Login: Meliketoaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/sesh/default.nix | 2 +-
 pkgs/top-level/all-packages.nix  | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/sesh/default.nix b/pkgs/tools/misc/sesh/default.nix
index 8a4bbabe3f61..107c467588cd 100644
--- a/pkgs/tools/misc/sesh/default.nix
+++ b/pkgs/tools/misc/sesh/default.nix
@@ -11,6 +11,6 @@ buildGoModule rec {
     sha256 = "sha256-8gn4YdKHurPbPuJ+AeCB7x9IDxTtHGpYUZCKlSdujcs=";
   };
 
-  vendorSha256 = "sha256-zt1/gE4bVj+3yr9n0kT2FMYMEmiooy3k1lQ77rN6sTk=";
+  vendorHash = "sha256-zt1/gE4bVj+3yr9n0kT2FMYMEmiooy3k1lQ77rN6sTk=";
 
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 869b115d5a1f..a741549c5cc6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29755,6 +29755,8 @@ with pkgs;
 
   scowl = callPackage ../data/misc/scowl { };
 
+  sesh = callPackage ../tools/misc/sesh { };
+
   seshat = callPackage ../data/fonts/seshat { };
 
   session-desktop = callPackage ../applications/networking/instant-messengers/session-desktop { };
