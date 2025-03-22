From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.torch[-bin]: 2.5.1 -> 2.6.0
Date: Sat, 22 Mar 2025 14:51:51 +0000
Message-ID: <377785.c2745306842@nixpkgs.nixlore.dev>
In-Reply-To: <377785@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785#issuecomment-2745306842
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ok for the XNNPACK fix. I guess we can apply the patch locally if needed.
> 
> Ok, please apply the patch locally. It seems that just bumping the dependency to newer commit introduced more issues :-/
> 
> Feel free to take over again.

`fetchpatch` doesn't work out as there are many conflicts.
I went for a simple `sed` call, but I think that the ARM build is still failing.
