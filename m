From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update `toPythonApplication` section according to RFC 140
Date: Thu, 14 Mar 2024 16:10:46 +0000
Message-ID: <294988.c1997817344@nixpkgs.nixlore.dev>
In-Reply-To: <294988@nixpkgs.nixlore.dev>
References: <294988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294988#issuecomment-1997817344
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Discussed in the docs team meeting today)

> > calling it an alternative doesn't seem right, isn't `by-name` the preferred way of doing things now?
> 
> `toPythonApplication` cals are currently inlined at `all-packages.nix`.

I think it's fine for something to be recommended even if older instances don't use the pattern (yet).
