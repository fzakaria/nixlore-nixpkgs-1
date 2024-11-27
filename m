From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] superlu: 5.2.1 -> 7.0.0; openmolcas: unpin Boost
Date: Wed, 27 Nov 2024 18:13:11 +0000
Message-ID: <359050.c2504527729@nixpkgs.nixlore.dev>
In-Reply-To: <359050@nixpkgs.nixlore.dev>
References: <359050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359050#issuecomment-2504527729
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how is openmolcas connected to superlu?

I think it isn't:
```bash
$ nix why-depends nixpkgs/master#openmolcas nixpkgs/master#superlu
this path will be fetched (0.20 MiB download, 0.63 MiB unpacked):
  /nix/store/df9zjr9xbip7qsbs4icy6wlmb5nsjwiv-superlu-5.2.1
'flake:nixpkgs/master#openmolcas' does not depend on 'flake:nixpkgs/master#superlu'
```

Otherwise unpinning boost in OpenMolcas is certainly a good idea :)
