From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_cataclysm-dda:_0.G_=E2=86=92_0.H,_clean_up_buil?= =?utf-8?q?dInputs,_fix_curses_build?=
Date: Mon, 04 Nov 2024 20:49:00 +0000
Message-ID: <353372.c2455673508@nixpkgs.nixlore.dev>
In-Reply-To: <353372@nixpkgs.nixlore.dev>
References: <353372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353372#issuecomment-2455673508
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might as well update it as well then. Tested this commit, seems to work fine

```
diff --git a/pkgs/games/cataclysm-dda/git.nix b/pkgs/games/cataclysm-dda/git.nix
index 495d5f97fb09..7defdefe6631 100644
--- a/pkgs/games/cataclysm-dda/git.nix
+++ b/pkgs/games/cataclysm-dda/git.nix
@@ -2,9 +2,9 @@
 , tiles ? true, Cocoa
 , debug ? false
 , useXdgDir ? false
-, version ? "2024-07-28"
-, rev ? "bfeb1fffc4179fed242a042f24b1c97f6cfaff3d"
-, sha256 ? "sha256-IodXEA+pWfDdR9huRXieP3+J3WZJO19C8PUPT18dFBw="
+, version ? "2024-11-03"
+, rev ? "6b9889633bcd0e6a10f2f0c4c85595b48a8d5c1e"
+, sha256 ? "sha256-f7K8gYpIedMhMzEdfln/tBlLk7o0p+Orlxkk6uvEsmM="
 }:
 
 let

```
