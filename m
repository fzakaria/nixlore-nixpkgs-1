From: "Samuel Rivas" <s.rivas-gonzalez@klarna.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] copilot: remove unused ref to emacs, rename package to copilot
Date: Wed, 27 Dec 2023 13:06:57 +0000
Message-ID: <277103.patch.66838e410b6b@nixpkgs.nixlore.dev>
In-Reply-To: <277103@nixpkgs.nixlore.dev>
References: <277103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277103/commits/66838e410b6b2a458182a16bb7c4b3ff4b7b4559
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/copilot/default.nix   | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/default.nix
index a252660fe7c3..efe18de7600e 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/default.nix
@@ -1,14 +1,13 @@
 {
   dash,
   editorconfig,
-  emacs,
   fetchFromGitHub,
   nodejs,
   s,
   trivialBuild,
 }:
 trivialBuild {
-  pname = "copilot-el";
+  pname = "copilot";
   version = "unstable-2023-12-26";
   src = fetchFromGitHub {
     owner = "zerolfx";
