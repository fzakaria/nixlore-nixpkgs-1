From: "cig0" <cig0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.yazi: Duplicate yazi-25.5.28 derivations when enabling programs.yazi.enable in NixOS 25.05
Date: Mon, 09 Jun 2025 12:23:29 +0000
Message-ID: <415094.c2955639995@nixpkgs.nixlore.dev>
In-Reply-To: <415094@nixpkgs.nixlore.dev>
References: <415094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415094#issuecomment-2955639995
X-GitHub-Login: cig0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's because of
> 
> [nixpkgs/nixos/modules/programs/yazi.nix](https://github.com/NixOS/nixpkgs/blob/3e3afe5174c561dee0df6f2c2b2236990146329f/nixos/modules/programs/yazi.nix#L109)
> 
> Line 109 in [3e3afe5](/NixOS/nixpkgs/commit/3e3afe5174c561dee0df6f2c2b2236990146329f)
> 
>  (cfg.package.override {

I'll take a look--thank you!
