From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: The Gostak
Date: Wed, 24 Apr 2024 17:56:34 +0000
Message-ID: <305010.c2075522862@nixpkgs.nixlore.dev>
In-Reply-To: <305010@nixpkgs.nixlore.dev>
References: <305010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305010#issuecomment-2075522862
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the most confusing thing I ever played!

There's an interpreter for it already in nixpkgs [gargoyle](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=Gargoyle)
```
nix-shell -p gargoyle --run "gargoyle ./gostak.z5"
```

Metadata
    homepage URL: https://ifdb.org/viewgame?id=w5s3sv43s3p98v45 (not sure if this is the original url or a game preservation  website)
    source URL: https://ifdb.org/viewgame?id=w5s3sv43s3p98v45
    license: freeware (I assume unfree shareware)
    platforms: (z-code?)
