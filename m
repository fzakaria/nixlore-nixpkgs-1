From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitignore: add .cursor to gitignore
Date: Fri, 20 Jun 2025 09:03:59 +0000
Message-ID: <418373.c2990370261@nixpkgs.nixlore.dev>
In-Reply-To: <418373@nixpkgs.nixlore.dev>
References: <418373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418373#issuecomment-2990370261
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Files originating from a specific developer tooling may be better ignored on the developer side than on a per project base IMHO. `git` supports global gitignore rules.
> 
> Example: [phip1611/nixos-configs@`48105e3`/common/modules/user-env/programs/cli/git.nix#L42](https://github.com/phip1611/nixos-configs/blob/48105e3e8f7810ad9a7973646f49af7a7bb64bf7/common/modules/user-env/programs/cli/git.nix#L42)
> 
> > I have specific cursor rules for nixpkgs, there is no way to place them anywhere else.
> 
> Or do you mean that the approach mentioned above doesn't work for you?

this is global ignore, right? I have cursor rules in many projects where they don't need to be ignored
