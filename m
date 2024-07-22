From: "noggynoggy" <noggynoggy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: noto-fonts-color-emoji (python311Packages.brotlipy)
Date: Mon, 22 Jul 2024 11:52:24 +0000
Message-ID: <328929.c2242770204@nixpkgs.nixlore.dev>
In-Reply-To: <328929@nixpkgs.nixlore.dev>
References: <328929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328929#issuecomment-2242770204
X-GitHub-Login: noggynoggy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't repro on 0c53b6b8c2a3e46c68e04417e247bba660689c9d, you sure you don't have some override or overlay in your config?

I do not. But something seems to be wrong with that host anyway, since the same config works on a different machine. 

Also everything is compiled from source on that host even though I disabled `enableParallelBuildingByDefault`. It still does not use Hydras cache from cache.nixos.org 

What could cause this?

Since this is obviously not a code issue, you may close this issue (or should I do it?)
