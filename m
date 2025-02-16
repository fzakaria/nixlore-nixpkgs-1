From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages: update package set
Date: Sun, 16 Feb 2025 17:49:06 +0000
Message-ID: <382557.c2661544809@nixpkgs.nixlore.dev>
In-Reply-To: <382557@nixpkgs.nixlore.dev>
References: <382557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382557#issuecomment-2661544809
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This blocks the `nixos-unstable` channel:
https://hydra.nixos.org/build/290082899/nixlog/1/tail

Simple test:
```bash
nix eval -f. nodePackages.graphql-cli.outPath
```
