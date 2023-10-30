From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd-container: add /run to squashfs
Date: Mon, 30 Oct 2023 15:31:11 +0000
Message-ID: <264276.c1785472003@nixpkgs.nixlore.dev>
In-Reply-To: <264276@nixpkgs.nixlore.dev>
References: <264276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264276#issuecomment-1785472003
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me that nix is supposed to handle /run not existing. Unless that is a stage 1 only thing, in which case we need thispr.
The other directories are necesarry so LXD can setup the mounts for the various things stage 1 would usually handle afaik. (/proc, etc)
