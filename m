From: "Casey Link" <unnamedrambler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] davis: 4.4.1 -> 4.4.2
Date: Thu, 04 Apr 2024 06:40:30 +0000
Message-ID: <301456.patch.7f17a67c5c76@nixpkgs.nixlore.dev>
In-Reply-To: <301456@nixpkgs.nixlore.dev>
References: <301456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301456/commits/7f17a67c5c7622546384b91cf5aad8e13aca5b91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/tchapi/davis/releases/tag/v4.4.2

Removed composer.lock from nixpkgs tree because upstream contains it.
---
 pkgs/by-name/da/davis/composer.lock    | 10650 -----------------------
 pkgs/by-name/da/davis/davis-data.patch |    78 -
 pkgs/by-name/da/davis/package.nix      |    22 +-
 3 files changed, 8 insertions(+), 10742 deletions(-)
 delete mode 100644 pkgs/by-name/da/davis/composer.lock
 delete mode 100644 pkgs/by-name/da/davis/davis-data.patch

[nixlore: this patch is 412887 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/da/davis/composer.lock b/pkgs/by-name/da/davis/composer.lock
diff --git a/pkgs/by-name/da/davis/davis-data.patch b/pkgs/by-name/da/davis/davis-data.patch
diff --git a/pkgs/by-name/da/davis/package.nix b/pkgs/by-name/da/davis/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/7f17a67c5c7622546384b91cf5aad8e13aca5b91.patch
