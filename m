From: "ophestra" <ophestra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix broken tarball URLs
Date: Fri, 29 Nov 2024 17:28:03 +0000
Message-ID: <360157.c2508187704@nixpkgs.nixlore.dev>
In-Reply-To: <360157@nixpkgs.nixlore.dev>
References: <360157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360157#issuecomment-2508187704
X-GitHub-Login: ophestra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Is there a command you're using to build without substituters? I'd like to try it myself.
> > 
> > 
> > Make sure samba's src is not present in the nix store then build with `--option build-use-substitutes true`.
> 
> Sorry, what's the command? I'm not getting any failures with `nix-build --option build-use-substitutes true -A samba --check`.

Sorry I mistyped, it should be `--option build-use-substitutes false`, and you'll need to garbage collect to get rid of src from the nix store.
