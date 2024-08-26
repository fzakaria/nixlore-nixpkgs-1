From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pystac-client: init at 0.8.3
Date: Mon, 26 Aug 2024 14:37:19 +0000
Message-ID: <337434.c2310376724@nixpkgs.nixlore.dev>
In-Reply-To: <337434@nixpkgs.nixlore.dev>
References: <337434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337434#issuecomment-2310376724
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

result of `nixpkgs-lint --include-unfinished-lints pkgs/development/python-modules/pystac-client` [1](https://github.com/natsukium/nixpkgs-lint/tree/620731fc7ec66b0c67e6b8ea039545f71ea78409)
```
Advice: starts with definite or indefinite article in description
    ╭─[pkgs/development/python-modules/pystac-client/default.nix:79:19]
    │
 79 │     description = "A Python client for working with STAC Catalogs and APIs";
    │                   ────────────────────────────┬────────────────────────────  
    │                                               ╰────────────────────────────── remove a definite/indefinite article from meta.description
────╯
Advice: pytest-benchmark in nativeCheckInputs
    ╭─[pkgs/development/python-modules/pystac-client/default.nix:41:5]
    │
 40 │ ╭─▶   nativeCheckInputs = [
 41 │ │       pytest-benchmark
    │ │       ────────┬───────  
    │ │               ╰───────── remove this from nativeCheckInputs or pass `--benchmark-disable` to pytestFlagsArray
    ┆ ┆   
 47 │ ├─▶   ];
    │ │          
    │ ╰────────── part of this list
────╯
```
