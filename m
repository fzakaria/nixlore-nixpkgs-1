From: "Toaster" <104159340+Meliketoaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Update pkgs/by-name/se/sesh/package.nix
Date: Sat, 10 Feb 2024 18:41:40 +0000
Message-ID: <287838.patch.a99b06842cab@nixpkgs.nixlore.dev>
In-Reply-To: <287838@nixpkgs.nixlore.dev>
References: <287838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287838/commits/a99b06842cab73b1cb5e7575e78cee70b7c25654
X-GitHub-Login: Meliketoaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ligthiago <142721811+Ligthiago@users.noreply.github.com>
---
 pkgs/by-name/se/sesh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sesh/package.nix b/pkgs/by-name/se/sesh/package.nix
index 00b67c5e1f97..bf8baadcd9ba 100644
--- a/pkgs/by-name/se/sesh/package.nix
+++ b/pkgs/by-name/se/sesh/package.nix
@@ -7,8 +7,8 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "joshmedeski";
     repo = "sesh";
-    rev = "be2badd29206f66803b76b62b23f6f5e05befe08";
-    sha256 = "sha256-8gn4YdKHurPbPuJ+AeCB7x9IDxTtHGpYUZCKlSdujcs=";
+    rev = "v${version}";
+    sha256 = "sha256-m/EcWh4wfna9PB/NN+MCRUsz5Er0OZ70AAumlKdrm/s=";
   };
 
   vendorHash = "sha256-zt1/gE4bVj+3yr9n0kT2FMYMEmiooy3k1lQ77rN6sTk=";
