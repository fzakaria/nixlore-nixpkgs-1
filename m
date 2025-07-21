From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst-full: Typst environment with a full set of Typst packages
Date: Mon, 21 Jul 2025 17:21:57 +0000
Message-ID: <421686.c3097667506@nixpkgs.nixlore.dev>
In-Reply-To: <421686@nixpkgs.nixlore.dev>
References: <421686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421686#issuecomment-3097667506
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't quite understand the full reasoning for this PR.

> The main reason here to make it a separate package is to integrate typst packages update into nixpkgs CI and have a more or less meaningful version number to represent changes of the typst package set.

But they are already evaled by Hydra, so I'm not quite sure what else this adds.

Are you trying to have a package that represents the version of the Universe repo as a whole? I don't understand the point of that either though if so. No one really cares what the version of the Universe repo is.

I can understand the value in a `typstFull` package, but I would just make it 
```
https://github.com/NixOS/nixpkgs/blob/fcef3397ff17a1be2a86a0298e63092e9b051c45/pkgs/by-name/ty/typst-full/package.nix#L9-L16
```
those lines and nothing else.
