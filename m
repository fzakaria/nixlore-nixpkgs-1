From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/anubis: Fix defaultOptions not applying user-defined settings
Date: Wed, 16 Apr 2025 07:03:06 +0000
Message-ID: <398790.c2808594213@nixpkgs.nixlore.dev>
In-Reply-To: <398790@nixpkgs.nixlore.dev>
References: <398790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398790#issuecomment-2808594213
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The default difficulty was reduced to 4 ([see source code](https://github.com/TecharoHQ/anubis/blob/df3509ec998d002e8bcef6285c7c0bc16b54d513/anubis.go#L19)), but upstream docs weren't updated.

Ah! Thanks for letting me know, I'll change that back then.

> Some might have reservations about removing `SOCKET_MODE`, but since the default set in the module is the same as upstream (and can still be set by users later), I believe this can be removed.

My thoughts exactly, the default is fine, and I think anyone who needs to change it would know what to look for/set anyways.
