From: "jdobonb" <jdobonb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord withVencord override not working
Date: Thu, 20 Jun 2024 14:44:57 +0000
Message-ID: <318608.c2180891219@nixpkgs.nixlore.dev>
In-Reply-To: <318608@nixpkgs.nixlore.dev>
References: <318608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318608#issuecomment-2180891219
X-GitHub-Login: jdobonb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I kinda have a similar issue with overriding Vencord, whenever I try to open the settings page it crashes with the following:
> 
> This is caused by a breaking change from upstream Discord — see [Vendicated/Vencord#2584](https://github.com/Vendicated/Vencord/issues/2584). This issue should be reserved for Nix-specific problems only.
> 
> Also, @kutu-dev has the issue ever been fixed on your end? If so, I think this issue could be closed

No luck so far installing the package through Home Manager using the nixpkgs master branch.
