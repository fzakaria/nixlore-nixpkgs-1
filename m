From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix.nix: Support new Nix 2.20 command syntax
Date: Tue, 05 Dec 2023 04:03:20 +0000
Message-ID: <271423.r1763900596@nixpkgs.nixlore.dev>
In-Reply-To: <271423@nixpkgs.nixlore.dev>
References: <271423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271423#pullrequestreview-1763900596
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can confirm that this fixes the issue. Tested with

```
nix-build nixos --arg configuration '{ nix.package = (import (fetchTarball "https://github.com/NixOS/nix/tarball/master")).default; }' -A config.environment.etc.'"nix/nix.conf"'.source
```

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
