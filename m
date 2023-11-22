From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pycairo: backport test fix
Date: Wed, 22 Nov 2023 17:26:40 +0000
Message-ID: <269158.c1823193652@nixpkgs.nixlore.dev>
In-Reply-To: <269158@nixpkgs.nixlore.dev>
References: <269158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269158#issuecomment-1823193652
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we even need this library at this point? Could we remove it completely instead? It's python 2 after all.

I am using a very popular gimp plugin resynthesizer, which is still on python2 (they are moving to python3, but very slowly). I think @leungbk is using folding@home which also depends on python2.

As long as python2 itself remains in nixpkgs, I think it would be valuable to upstream _small_ fixes to keep these cool apps working. Otherwise, they might just die, like tears in rain...
