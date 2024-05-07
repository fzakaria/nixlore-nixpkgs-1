From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rke2: add rke2 service
Date: Tue, 07 May 2024 14:22:02 +0000
Message-ID: <308090.c2098528703@nixpkgs.nixlore.dev>
In-Reply-To: <308090@nixpkgs.nixlore.dev>
References: <308090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308090#issuecomment-2098528703
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, keep commits squashed. A single commit per NixOS module (nixos/rke2: xxx), NixOS test (nixos/tests/rke2: xxx) is ideal. Unless you are doing something unusual. But as you are adding it new, it should be a single commit.
> 
> Also add the test to the rke2 package (rke2: xxx), such that for whatever change to package it gets triggered and tested.

On commit messages, it should be:
* Package: `rke2: xxx`
* NixOS module:  `nixos/rke2: xxx`
* NixOS test: `nixos/tests/rke2: xxx`

Also, please squash commits. Which would mean: A single commit per package, nixos module, nixos test.

Hope it makes sense.
