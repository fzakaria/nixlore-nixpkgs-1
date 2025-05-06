From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] sourcehut.*: update
Date: Tue, 06 May 2025 16:33:39 +0000
Message-ID: <404203.c2855232168@nixpkgs.nixlore.dev>
In-Reply-To: <404203@nixpkgs.nixlore.dev>
References: <404203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404203#issuecomment-2855232168
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At least builds.sr.ht needs [core-go commit 6ba248d8b](https://git.sr.ht/~sircmpwn/core-go/commit/6ba248d8be1b8406d106daa4cae13f0c810bae30) for redis unix sockets to work. 
>
> I guess we can patch the core-go dependency by overriding [`goModules`](https://nixos.org/manual/nixpkgs/unstable/#buildGoModule-goModules-override)?

I've overridden the dependency for `builds` using patches but other services need this as well. I'm not familiar with `goModules` overrides, would using them be simpler than individual patches?
