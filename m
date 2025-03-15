From: "Norbert Melzer" <timmelzer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yeoman: unbreak package
Date: Sat, 15 Mar 2025 13:59:23 +0000
Message-ID: <390136.patch.51904f228cb9@nixpkgs.nixlore.dev>
In-Reply-To: <390136@nixpkgs.nixlore.dev>
References: <390136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390136/commits/51904f228cb9f685aae1ebf404fccb22e2f03103
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is done via a vendored lock file, that does not contain the faulty
dependency anymore.
---
 pkgs/by-name/yo/yo/package-lock.json | 18492 +++++++++++++++++++++++++
 pkgs/by-name/yo/yo/package.nix       |    12 +-
 2 files changed, 18502 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/yo/yo/package-lock.json

[nixlore: this patch is 694907 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/yo/yo/package-lock.json b/pkgs/by-name/yo/yo/package-lock.json
diff --git a/pkgs/by-name/yo/yo/package.nix b/pkgs/by-name/yo/yo/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/51904f228cb9f685aae1ebf404fccb22e2f03103.patch
