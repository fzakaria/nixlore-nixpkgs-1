From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: x86_64-linux builder for darwin is slow; no Rosetta
Date: Fri, 15 Dec 2023 09:16:28 +0000
Message-ID: <262941.c1857539115@nixpkgs.nixlore.dev>
In-Reply-To: <262941@nixpkgs.nixlore.dev>
References: <262941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262941#issuecomment-1857539115
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been working on a lightweight CLI for running NixOS VMs using Rosetta and use this actively as my builder:
* https://github.com/arianvp/server-optimised-nixos/tree/runvf-rewrite/runvf

The blocker for upstreaming is that nixpkgs doesn't have a modern enough MacOS SDK for it to compile.
