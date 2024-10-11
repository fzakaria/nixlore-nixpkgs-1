From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] OWNERS: make the Emacs team own Emacs docs
Date: Fri, 11 Oct 2024 19:20:24 +0000
Message-ID: <347973.patch.961d9c049c39@nixpkgs.nixlore.dev>
In-Reply-To: <347973@nixpkgs.nixlore.dev>
References: <347973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347973/commits/961d9c049c39333b28e15becc436c3f761425875
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 18b343079155..2ad493fbc279 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -270,6 +270,8 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/applications/editors/emacs/elisp-packages @NixOS/emacs
 /pkgs/applications/editors/emacs                @NixOS/emacs
 /pkgs/top-level/emacs-packages.nix              @NixOS/emacs
+/doc/packages/emacs.section.md                  @NixOS/emacs
+/nixos/modules/services/editors/emacs.md        @NixOS/emacs
 
 # Kakoune
 /pkgs/applications/editors/kakoune     @philiptaron
