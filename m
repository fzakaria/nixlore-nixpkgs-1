From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: enable parallel building
Date: Mon, 19 Aug 2024 23:00:20 +0000
Message-ID: <335886.c2297661225@nixpkgs.nixlore.dev>
In-Reply-To: <335886@nixpkgs.nixlore.dev>
References: <335886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335886#issuecomment-2297661225
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `pkgs/by-name/cm/cmake/setup-hook.sh` sets enable parallel building by default.
> 
> ouch, thanks! is this exists for other build-systems/etc?

I think it also applies to meson, not sure about others.
