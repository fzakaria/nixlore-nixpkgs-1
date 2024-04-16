From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: Backport #300343 to release 23.11
Date: Tue, 16 Apr 2024 10:09:25 +0000
Message-ID: <303733.c2058726034@nixpkgs.nixlore.dev>
In-Reply-To: <303733@nixpkgs.nixlore.dev>
References: <303733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303733#issuecomment-2058726034
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> couldn't figure out how to reproduce the issue locally

In nixpkgs checkout you simply run e.g.
```bash
nix build -f nixos/release.nix options
```

EDIT: or generally, if I should follow the linked Hydra job more precisely, it would be a bit longer equivalent:
```bash
nix build -f nixos/release-combined.nix nixos.options
```
