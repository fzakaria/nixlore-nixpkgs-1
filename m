From: "raehik" <raehik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: unbreak bytezap
Date: Fri, 09 Aug 2024 16:27:46 +0000
Message-ID: <333364.c2278318909@nixpkgs.nixlore.dev>
In-Reply-To: <333364@nixpkgs.nixlore.dev>
References: <333364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333364#issuecomment-2278318909
X-GitHub-Login: raehik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After modifying `broken.yaml` you can run `maintainers/scripts/haskell/regenerate-hackage-packages.sh`, and then your package will be actually unbroken.

I tried this, but received a failure due to doctest failing some tests:

```
  1) Cabal.Options.pathOptions is the set of options that are unique to 'cabal path'
       uncaught exception: IOException of type NoSuchThing
       cabal: readCreateProcess: posix_spawnp: does not exist (No such file or directory)
```

The rest all follow this pattern.
