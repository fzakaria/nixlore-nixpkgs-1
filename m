From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] freetube: add ryand56 to maintainers
Date: Sun, 27 Oct 2024 02:37:34 +0000
Message-ID: <351551.patch.5cff5e28e648@nixpkgs.nixlore.dev>
In-Reply-To: <351551@nixpkgs.nixlore.dev>
References: <351551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351551/commits/5cff5e28e6486312fef053c23e6cca4d2ac36c5f
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/freetube/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
index ffe9beea5cd8..80192a9fa43d 100644
--- a/pkgs/applications/video/freetube/default.nix
+++ b/pkgs/applications/video/freetube/default.nix
@@ -55,6 +55,7 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       ryneeverett
       alyaeanyx
+      ryand56
     ];
     inherit (electron.meta) platforms;
     mainProgram = "freetube";
