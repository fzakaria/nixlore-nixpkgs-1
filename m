From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomadnet: init alias
Date: Wed, 21 May 2025 13:42:48 +0000
Message-ID: <408761.c2898022274@nixpkgs.nixlore.dev>
In-Reply-To: <408761@nixpkgs.nixlore.dev>
References: <408761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408761#issuecomment-2898022274
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://search.nixos.org/packages?channel=unstable&show=python313Packages.nomadnet&from=0&size=50&sort=relevance&type=packages&query=nomadnet
> 
> This package provides no programs.

```
qbit@europa[0]:~/src/nixpkgs(nomadnet-alias)% env NIXPKGS_ALLOW_UNFREE=1 nix-build -A nomadnet
/nix/store/j04rfr71pmj22c8hs40aw1crg63pa6nd-python3.12-nomadnet-0.7.0
qbit@europa[0]:~/src/nixpkgs(nomadnet-alias)% ls /nix/store/j04rfr71pmj22c8hs40aw1crg63pa6nd-python3.12-nomadnet-0.7.0/bin
nomadnet
qbit@europa[0]:~/src/nixpkgs(nomadnet-alias)%
```
