From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: fixes for pkgsCross.ucrt64
Date: Wed, 12 Feb 2025 02:07:45 +0000
Message-ID: <357744.c2652481665@nixpkgs.nixlore.dev>
In-Reply-To: <357744@nixpkgs.nixlore.dev>
References: <357744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357744#issuecomment-2652481665
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Understood, though release-cross.nix is kind of a jobset of failures in some ways…

Oh heh then I guess it's fine, added microlens and kept hello commented

> Whatever suits you. I think we could definitely land parts of it, e.g. the split sections stuff.

I just noticed for some reason the win32 patch isn't needed when building 9.12 so guess I'll just toss that out as well as the rts backport and simply not bother with 9.10 at all
