From: "Sam A. Horvath-Hunt" <hello@samhh.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] turbo: 1.11.3 -> 1.13.2
Date: Fri, 05 Apr 2024 09:32:38 +0000
Message-ID: <301781.patch.53248e5576a9@nixpkgs.nixlore.dev>
In-Reply-To: <301781@nixpkgs.nixlore.dev>
References: <301781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301781/commits/53248e5576a9e0695cf049d5f98f61e34a3df7f6
X-GitHub-Login: samhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its Cargo definition now includes a Git dependency,
hence the change to cargoLock.
---
 pkgs/tools/misc/turbo/Cargo.lock  | 13638 ++++++++++++++++++++++++++++
 pkgs/tools/misc/turbo/default.nix |     9 +-
 2 files changed, 13644 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/tools/misc/turbo/Cargo.lock

[nixlore: this patch is 332690 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/misc/turbo/Cargo.lock b/pkgs/tools/misc/turbo/Cargo.lock
diff --git a/pkgs/tools/misc/turbo/default.nix b/pkgs/tools/misc/turbo/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/53248e5576a9e0695cf049d5f98f61e34a3df7f6.patch
