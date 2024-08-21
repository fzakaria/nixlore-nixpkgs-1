From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .
Date: Wed, 21 Aug 2024 12:11:31 +0000
Message-ID: <336186.c2301900380@nixpkgs.nixlore.dev>
In-Reply-To: <336186@nixpkgs.nixlore.dev>
References: <336186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336186#issuecomment-2301900380
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try it.
> 
> ```nix
> systemd.user.extraConfig = ''
>   DefaultEnvironment="PATH=/run/wrappers/bin:/etc/profiles/per-user/%u/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin"
> '';
> ```

this is PATH overwrite? or it's just me understood it wrong? :D
