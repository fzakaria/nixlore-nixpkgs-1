From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules: Add security.pki.caBundle option and make all services use it for CA bundles
Date: Fri, 01 Nov 2024 07:23:40 +0000
Message-ID: <352244.c2451425383@nixpkgs.nixlore.dev>
In-Reply-To: <352244@nixpkgs.nixlore.dev>
References: <352244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352244#issuecomment-2451425383
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what command to run to reproduce the ofborg/CI fail.

`HOME=/homeless-shelter NIX_PATH=nixpkgs=$(pwd) nix-instantiate --arg nixpkgs '{ outPath=./.; revCount=999999; shortRev="d37c608"; rev="d37c6088c292178843c2bb0dc1ccfdc92d5d8249"; }' ./pkgs/top-level/release.nix -A manual --option restrict-eval true --show-trace --argstr system x86_64-linux`  works fine for me.
