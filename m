From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add rpath to libGLESv2.so from libANGLE
Date: Mon, 27 Nov 2023 13:06:48 +0000
Message-ID: <269345.c1827800178@nixpkgs.nixlore.dev>
In-Reply-To: <269345@nixpkgs.nixlore.dev>
References: <269345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269345#issuecomment-1827800178
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  complete `nix flake info` output
Resolved URL:  git+file:///home/nanashi/Documents/projects/sysconf
Locked URL:    git+file:///home/nanashi/Documents/projects/sysconf
Path:          /nix/store/ljg8h42v5d1s9yyqpzqcr54brn965176-source
Revision:      23cbf666bacb96c5a58dae91cd7e1e3fd7110b8b-dirty
Last modified: 2023-07-31 12:24:34
Inputs:
├───agenix: github:ryantm/agenix/daf42cb35b2dc614d1551e37f96406e4c4a2d3e4
│   ├───darwin: github:lnl7/nix-darwin/87b9d090ad39b25b2400029c64825fc2a8868943
│   │   └───nixpkgs follows input 'agenix/nixpkgs'
│   ├───home-manager: github:nix-community/home-manager/32d3e39c491e2f91152c84f8ad8b003420eab0a1
│   │   └───nixpkgs follows input 'agenix/nixpkgs'
│   └───nixpkgs follows input 'nixpkgs'
├───devenv: github:cachix/devenv/c8778e3dc30eb9043e218aaa3861d42d4992de77
│   ├───flake-compat: github:edolstra/flake-compat/35bb57c0c8d8b62bbfd284272c928ceb64ddbde9
│   ├───nix: github:domenkozar/nix/7c91803598ffbcfe4a55c44ac6d49b2cf07a527f
│   │   ├───lowdown-src: github:kristapsdz/lowdown/d2c2b44ff6c27b936ec27358a2653caaef8f73b8
│   │   ├───nixpkgs follows input 'devenv/nixpkgs'
│   │   └───nixpkgs-regression: github:NixOS/nixpkgs/215d4d0fd80ca5163643b03a33fde804a29cc1e2
│   ├───nixpkgs follows input 'nixpkgs'
│   └───pre-commit-hooks: github:cachix/pre-commit-hooks.nix/6881eb2ae5d8a3516e34714e7a90d9d95914c4dc
│       ├───flake-compat follows input 'devenv/flake-compat'
│       ├───flake-utils: github:numtide/flake-utils/5aed5285a952e0b949eb3ba02c12fa4fcfef535f
│       ├───gitignore: github:hercules-ci/gitignore.nix/a20de23b925fd8264fd7fad6454652e142fd7f73
│       │   └───nixpkgs follows input 'devenv/pre-commit-hooks/nixpkgs'
│       ├───nixpkgs follows input 'devenv/nixpkgs'
│       └───nixpkgs-stable: github:NixOS/nixpkgs/9b8e5abb18324c7fe9f07cb100c3cd4a29cda8b8
├───emacs-overlay: github:nix-community/emacs-overlay/2527e1367b92eea59652378b88108b162484e7d1
│   ├───flake-utils: github:numtide/flake-utils/ff7b65b44d01cf9ba6a71320833626af21126384
│   │   └───systems: github:nix-systems/default/da67096a3b9bf56a91d16901293e51ba5b49a27e
│   ├───nixpkgs: github:NixOS/nixpkgs/5a09cb4b393d58f9ed0d9ca1555016a8543c2ac8
│   └───nixpkgs-stable: github:NixOS/nixpkgs/d2e4de209881b38392933fabf303cde3454b0b4c
├───home-manager: github:nix-community/home-manager/db1878f013b52ba5e4034db7c1b63e8d04173a86
│   └───nixpkgs follows input 'nixpkgs'
└───nixpkgs: github:NixOS/nixpkgs/5a09cb4b393d58f9ed0d9ca1555016a8543c2ac8

This is the commit: https://github.com/NixOS/nixpkgs/commit/5a09cb4b393d58f9ed0d9ca1555016a8543c2ac8
