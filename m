From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv/freebsd: fixes from staging
Date: Sun, 21 Dec 2025 04:56:05 +0000
Message-ID: <415174.c3678455414@nixpkgs.nixlore.dev>
In-Reply-To: <415174@nixpkgs.nixlore.dev>
References: <415174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415174#issuecomment-3678455414
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I noticed these problems when working on #414321 and #414573. You might want to merge `master` into `staging-next` to double check that I didn't cause any further breakage with those.
> 
> libiconv seems to be broken on freebsd, looks like it may have been caused by #414573.

@Ericson2314 Could I bother you to take a look at this please, I'm not really sure what to do with it besides just reverting your change for freebsd.
