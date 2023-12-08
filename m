From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fcitx5` unable to work in `tor-browser` in `xfce`
Date: Fri, 08 Dec 2023 14:44:16 +0000
Message-ID: <272670.c1847302482@nixpkgs.nixlore.dev>
In-Reply-To: <272670@nixpkgs.nixlore.dev>
References: <272670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272670#issuecomment-1847302482
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think these cosmetic issues can actually be seen as a feature since it could, in theory, reduce some fingerprints? But it's up to upstream to fix these loose ends, no reason to ask users to sanitize their environment.

Upstream Tor Browser doesn't do this, though, it could just as well go in the other direction and make users' fingerprints more unique. At least compared to other non-nixpkgs Linux users. Anyway, I don't think it's Nixpkgs's responsibility to add another layer of protection over upstream. And we don't have the same expertise to truly judge the effect our changes have (I'm speaking for all active `tor-browser` package maintainers, I think).
