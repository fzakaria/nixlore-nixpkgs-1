From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: keep the `utillinux` alias until `node2nix` is phased out
Date: Tue, 22 Oct 2024 17:52:44 +0000
Message-ID: <349783.c2429902207@nixpkgs.nixlore.dev>
In-Reply-To: <349783@nixpkgs.nixlore.dev>
References: <349783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349783#issuecomment-2429902207
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This breaks my `nixos-rebuild --switch` with:
> > > error: 'utillinux' has been renamed to/replaced by 'util-linux'
> > 
> > 
> > because of [`master`/pkgs/development/node-packages/node-env.nix#L7](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/node-env.nix?rgh-link-date=2024-10-22T17%3A37%3A29Z#L7)
> 
> This fixes that

Apparently I need more sleep. I read the diff backwards
