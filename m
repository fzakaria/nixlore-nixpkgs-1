From: "goofansu" <goofansu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish error when ``programs.fish.vendor.config.enable = true``
Date: Fri, 20 Oct 2023 09:02:33 +0000
Message-ID: <261777.c1772354071@nixpkgs.nixlore.dev>
In-Reply-To: <261777@nixpkgs.nixlore.dev>
References: <261777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261777#issuecomment-1772354071
X-GitHub-Login: goofansu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the same problem after updating packages with:
```shell
cd nix-config
nix flake update
darwin-rebuild switch --flake .
```

But starting new shells don't have the problem, so I restarted all existing shells.

nix-info:
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
