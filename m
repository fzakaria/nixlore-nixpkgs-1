From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-packages: regenerate
Date: Thu, 02 Nov 2023 07:26:54 +0000
Message-ID: <264963.patch.d57dc4b69930@nixpkgs.nixlore.dev>
In-Reply-To: <264963@nixpkgs.nixlore.dev>
References: <264963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264963/commits/d57dc4b6993018ed347f3302848d9afc98a0b562
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes mathjax-node-cli eval, and possibly also others.
---
 .../node-packages/node-packages.nix           | 9295 ++++++++---------
 1 file changed, 4505 insertions(+), 4790 deletions(-)

[nixlore: this patch is 820147 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d57dc4b6993018ed347f3302848d9afc98a0b562.patch
