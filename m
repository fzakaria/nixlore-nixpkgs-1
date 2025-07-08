From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dim: regenerate lockfile
Date: Tue, 08 Jul 2025 15:19:26 +0000
Message-ID: <423508.patch.0e5759866841@nixpkgs.nixlore.dev>
In-Reply-To: <423508@nixpkgs.nixlore.dev>
References: <423508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423508/commits/0e575986684137a89cdcafec5d3ea57e50acbab0
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates some vulnerable dependencies.
---
 pkgs/by-name/di/dim/package-lock.json | 10234 ++++++++++++------------
 pkgs/by-name/di/dim/package.nix       |     2 +-
 2 files changed, 4990 insertions(+), 5246 deletions(-)

[nixlore: this patch is 898647 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/di/dim/package-lock.json b/pkgs/by-name/di/dim/package-lock.json
diff --git a/pkgs/by-name/di/dim/package.nix b/pkgs/by-name/di/dim/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0e575986684137a89cdcafec5d3ea57e50acbab0.patch
