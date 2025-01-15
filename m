From: "Hadi" <hadilq.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv fix extras;google;auto
Date: Wed, 15 Jan 2025 16:25:47 +0000
Message-ID: <374102.patch.1ce07cfcbc31@nixpkgs.nixlore.dev>
In-Reply-To: <374102@nixpkgs.nixlore.dev>
References: <374102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374102/commits/1ce07cfcbc31e1617fd93b17ceeff120600b5fed
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix SDL_CreateWindowRenderer's problem while initiating the desktop-head-unit

androidenv: format extras.nix

adding android-automotive-sys-img2-1.xml and ran mkrepo.sh which updated the packages

androidenv: apply nixfmt-rfc-style
---
 .../androidenv/compose-android-packages.nix   |   19 +-
 .../examples/shell-with-emulator.nix          |    2 +-
 .../examples/shell-without-emulator.nix       |    2 +-
 .../mobile/androidenv/examples/shell.nix      |    9 +-
 pkgs/development/mobile/androidenv/extras.nix |   39 +
 pkgs/development/mobile/androidenv/mkrepo.rb  |   22 +-
 pkgs/development/mobile/androidenv/mkrepo.sh  |    1 +
 pkgs/development/mobile/androidenv/repo.json  | 6393 +++++++++++------
 8 files changed, 4138 insertions(+), 2349 deletions(-)
 create mode 100644 pkgs/development/mobile/androidenv/extras.nix

[nixlore: this patch is 670966 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
diff --git a/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix b/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix
diff --git a/pkgs/development/mobile/androidenv/examples/shell-without-emulator.nix b/pkgs/development/mobile/androidenv/examples/shell-without-emulator.nix
diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
diff --git a/pkgs/development/mobile/androidenv/extras.nix b/pkgs/development/mobile/androidenv/extras.nix
diff --git a/pkgs/development/mobile/androidenv/mkrepo.rb b/pkgs/development/mobile/androidenv/mkrepo.rb
diff --git a/pkgs/development/mobile/androidenv/mkrepo.sh b/pkgs/development/mobile/androidenv/mkrepo.sh
diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/1ce07cfcbc31e1617fd93b17ceeff120600b5fed.patch
