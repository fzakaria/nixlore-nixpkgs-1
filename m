From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-dkms: 1.0.13 -> 1.0.16
Date: Fri, 18 Oct 2024 01:05:06 +0000
Message-ID: <349177.c2421016671@nixpkgs.nixlore.dev>
In-Reply-To: <349177@nixpkgs.nixlore.dev>
References: <349177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349177#issuecomment-2421016671
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @ahoneybun, great to see you here. The way I would test this is:
> 
>     1. Clone nixpkgs.git locally, and either check out the exact commit my system is already at, or just the `nixos-YY.MM` or `nixos-unstable` channel branch[1] matching my system.
> 
>     2. Cherry pick this commit.
> 
>     3. Run `nixos-rebuild boot -Q -I nixpkgs=/path/to/local/nixpkgs.git`, confirm that the updated module is built in the output, then reboot into the new system.
> 
> 
> Thanks in advance for testing this. The nixpkgs-review run confirmed that it builds against the latest 6.11 kernel as well as older ones, but I haven't booted into it yet on NixOS ($otherDistros went fine).
> 
> On that note: would you be interested in taking over for me maintaining these three kernel modules in Nixpkgs? Once this is merged, I am planning to orphan of all of my packages in Nixpkgs except for nvd, as my involvement with Nix has been basically limited to just nvd for quite a while. Well, that plus a legacy Nix system at work :).
> 
> [1] https://wiki.nixos.org/wiki/Channel_branches

I may be willing to if you stay around for some questions as I have just been maintaining a few COSMIC packages but no modules.
