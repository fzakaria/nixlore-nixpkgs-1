From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-dkms: 1.0.13 -> 1.0.16
Date: Fri, 18 Oct 2024 01:25:05 +0000
Message-ID: <349177.c2421035348@nixpkgs.nixlore.dev>
In-Reply-To: <349177@nixpkgs.nixlore.dev>
References: <349177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349177#issuecomment-2421035348
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I may be willing to if you stay around for some questions as I have just been maintaining a few COSMIC packages but no modules.
> 
> I'm happy to share any knowledge I have.
> 
> > From my understanding I am using Flakes:
> 
> I think you could set flake.nix's `inputs.nixpkgs.url` to your local nixpkgs path then, either as a literal path or a `"path:..."` string, if I'm reading the manual correctly:
> 
> https://nix.dev/manual/nix/2.18/command-ref/new-cli/nix3-flake.html#path-like-syntax

Thank you very much and I look forward to getting system76-io-dkms updated as well:

https://github.com/NixOS/nixpkgs/pull/349436

I think that's similar to how I tested my nixos-hardware PR for the system76 galp5-1650. I most likely will just do a normal NixOS install using their official installer to make it easier to test.
