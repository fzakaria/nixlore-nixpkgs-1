From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Mon, 27 May 2024 17:05:41 +0000
Message-ID: <295155.c2133841292@nixpkgs.nixlore.dev>
In-Reply-To: <295155@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#issuecomment-2133841292
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm in favor of backporting this, but i will ask the release managers before doing so.
> 
> Just a quick idea which may avoid that: The only breaking change as i see it is the _switch_ to `hareHook` where `hare` is wrapped with `-a $arch`. Is is it possible to instead only wrap `hare` in `pkgsCross` only, and leave `hare` unwrapped in `pkgs`? Then there would be no breaking change and we could backport it even after release

Is there a way to distinguish when the derivation is in `pkgsCross`? If there is, I think there would no trouble in only wrapping the hare binary if in it.
