From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzfse: modernize derivation
Date: Thu, 17 Oct 2024 17:51:02 +0000
Message-ID: <348766.c2420146666@nixpkgs.nixlore.dev>
In-Reply-To: <348766@nixpkgs.nixlore.dev>
References: <348766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348766#issuecomment-2420146666
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It would be better if each change would be made in a separate commit here, such as nixfmt, removing `with lib`, etc.
> 
> nixfmt? I did no such thing. My alphabetization just happened to coincide; the package was already fmted. Please point me to where it says `with lib` should be a separate commit, because by that format, replacing rec with finalAttrs should be a separate commit as well.

I thought you had formatted. But not necessarily it needs to be a separate commit, but it would be better if the commit explained everything that the commit does, and `replace sha256 with hash` is not the only thing being done. So it could have a message such as `modernize derivation` or something like that

https://github.com/NixOS/nixpkgs/blob/73bd40281687e5bd0dadb63b34865231fd20e7e4/CONTRIBUTING.md?plain=1#L497
