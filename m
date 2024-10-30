From: "NovaViper" <coder.nova99@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libinput-gestures: fix rev link Previous commit forgot an `s` in `refs`, making the link 404
Date: Wed, 30 Oct 2024 03:36:37 +0000
Message-ID: <352268.patch.d68e4cd12384@nixpkgs.nixlore.dev>
In-Reply-To: <352268@nixpkgs.nixlore.dev>
References: <352268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352268/commits/d68e4cd1238422371e8d27b6abb40e6f52237f54
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Eman Resu <78693624+llakala@users.noreply.github.com>
(cherry picked from commit 7294f7567aeda6a47d72c864ce7496d6db35ab8c)
---
 pkgs/tools/inputmethods/libinput-gestures/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/libinput-gestures/default.nix b/pkgs/tools/inputmethods/libinput-gestures/default.nix
index d8439d6c1468..07489693e1d3 100644
--- a/pkgs/tools/inputmethods/libinput-gestures/default.nix
+++ b/pkgs/tools/inputmethods/libinput-gestures/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "bulletmark";
     repo = "libinput-gestures";
-    rev = "ref/tags/${finalAttrs.version}";
+    rev = "refs/tags/${finalAttrs.version}";
     hash = "sha256-eMXNlSgQSuN+/5SXJQjsylC1ygHS87sIEmnVGFk3pzA=";
   };
   patches = [
