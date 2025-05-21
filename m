From: "ilsubyeega" <ilsubyeega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications are slow in Plasma
Date: Wed, 21 May 2025 08:37:03 +0000
Message-ID: <363068.c2897096363@nixpkgs.nixlore.dev>
In-Reply-To: <363068@nixpkgs.nixlore.dev>
References: <363068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363068#issuecomment-2897096363
X-GitHub-Login: ilsubyeega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@ilsubyeega](https://github.com/ilsubyeega) Maybe you can try/test this solution I am testing: https://github.com/alexjp/env-dedup
> 
> It should clean up duplicate variables (at least it does here, seems to work and is fast, but haven't tested it thoroughly).

@alexjp 

I've tried at fresh installation of NixOS 25.05 Plasma, It does not seems to be worked as expected. (maybe I might be wrong that plasma was pretty slow as default)
Did compile dynamic libraries and then append `LD_PRELOAD` to system environment.

Just in case, try using `QT_DEBUG_PLUGINS=1` for verbose qt log.
