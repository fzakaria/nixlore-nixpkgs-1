From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serverless: regenerate lockfile
Date: Thu, 10 Jul 2025 01:22:02 +0000
Message-ID: <423930.patch.b287d3caf56b@nixpkgs.nixlore.dev>
In-Reply-To: <423930@nixpkgs.nixlore.dev>
References: <423930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423930/commits/b287d3caf56b70ec4b30e93d95898b225bceacee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes some vulnerable dependencies.

(cherry picked from commit 3715709b7fb94c018c2998e921b3376e1fa6cadd)
---
 pkgs/by-name/se/serverless/package-lock.json | 6165 ++++++++++++------
 pkgs/by-name/se/serverless/package.nix       |    2 +-
 2 files changed, 4027 insertions(+), 2140 deletions(-)

[nixlore: this patch is 602952 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/se/serverless/package-lock.json b/pkgs/by-name/se/serverless/package-lock.json
diff --git a/pkgs/by-name/se/serverless/package.nix b/pkgs/by-name/se/serverless/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b287d3caf56b70ec4b30e93d95898b225bceacee.patch
