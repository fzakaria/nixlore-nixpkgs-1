From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Rename nixfmt to nixfmt-classic
Date: Tue, 02 Apr 2024 21:10:38 +0000
Message-ID: <300468.c2033107369@nixpkgs.nixlore.dev>
In-Reply-To: <300468@nixpkgs.nixlore.dev>
References: <300468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300468#issuecomment-2033107369
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ Oh no, I mean instead of changing each `default.nix` file, keep those the same, and just do this in `all-packages.nix`:

```nix
  foo = callPackage ./foo.nix {
    nixfmt = nixfmt-classic;
  };
```
