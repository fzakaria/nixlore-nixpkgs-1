From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdigidocpp: drop xercesc and xsd, drop xsd entirely
Date: Wed, 02 Apr 2025 19:42:12 +0000
Message-ID: <395543.c2773555786@nixpkgs.nixlore.dev>
In-Reply-To: <395543@nixpkgs.nixlore.dev>
References: <395543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395543#issuecomment-2773555786
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can also just drop the unused dependencies, and mark xsd as broken. Not really aiming to attempt bumping and hoping it'll fix it, just for the eventuality of someone using this outside of nixpkgs.
> 
> Even if upstream did a few more releases, it hasn't been touched in nixpkgs for years, is not referenced anywhere else, and also one of the only two remaining packages using `gcc9Stdenv`, so I'd rather see it removed.

Just pointing out that what you said is inaccurate.

I myself now prompted removal of the unused `textproc/xsd` in OpenBSD after removing unlisting it as unused dependency of libdigidocpp (for which I ported and imported it) and confirming that nothing else ever required it (and likely never will).
