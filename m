From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: enable by default
Date: Wed, 11 Jun 2025 20:43:15 +0000
Message-ID: <415640.c2964100445@nixpkgs.nixlore.dev>
In-Reply-To: <415640@nixpkgs.nixlore.dev>
References: <415640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415640#issuecomment-2964100445
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > One note (nonblocking): might be nice if we got some form of `package` option.
> 
> Agreed, I can't believe we are still adding new modules without `.package` options to NixOS, forcing either overlays or replacing/avoiding the module entirely.
> 
> Also if you add the package that way, you'll want to use `lib.hiPrio`, otherwise the precedence is ill-defined.
> 

The `system.rebuild` module is supposed to be temporary and will probably be removed once `nixos-rebuild` is removed.

I think the overlay in this case is the way to go.
