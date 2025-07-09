From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serverless: regenerate lockfile
Date: Wed, 09 Jul 2025 17:41:18 +0000
Message-ID: <423848.patch.3715709b7fb9@nixpkgs.nixlore.dev>
In-Reply-To: <423848@nixpkgs.nixlore.dev>
References: <423848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423848/commits/3715709b7fb94c018c2998e921b3376e1fa6cadd
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes some vulnerable dependencies.
---
 pkgs/by-name/se/serverless/package-lock.json | 6165 ++++++++++++------
 pkgs/by-name/se/serverless/package.nix       |    2 +-
 2 files changed, 4027 insertions(+), 2140 deletions(-)

[nixlore: this patch is 602882 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/se/serverless/package-lock.json b/pkgs/by-name/se/serverless/package-lock.json
diff --git a/pkgs/by-name/se/serverless/package.nix b/pkgs/by-name/se/serverless/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3715709b7fb94c018c2998e921b3376e1fa6cadd.patch
