From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Mon, 05 May 2025 17:40:22 +0000
Message-ID: <397658.c2851825473@nixpkgs.nixlore.dev>
In-Reply-To: <397658@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#issuecomment-2851825473
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I see a CI error on aarch64-linux.

I cannot see it. Can you link it?

> I suspect this platform might be officially unsupported,

Probably: artifacts for it are not listed in the upstream `pyproject.toml`.

> and in that case it could be removed from `meta.platforms`.
> In either case, please put a link to upstream either near `meta.broken` or near `meta.platforms`.


I'll do that, and push up eventual aarch64 support for another PR.
