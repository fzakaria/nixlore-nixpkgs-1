From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] freebsd: various improvements and new packages
Date: Tue, 28 May 2024 06:06:06 +0000
Message-ID: <315176.rc1616640931@nixpkgs.nixlore.dev>
In-Reply-To: <315176.patch.ce0a5ce3400e@nixpkgs.nixlore.dev>
References: <315176@nixpkgs.nixlore.dev> <315176.patch.ce0a5ce3400e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315176#discussion_r1616640931
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/localedef.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/localedef.patch
> @@ -0,0 +1,209 @@
> [...]
> ++	{ "IS4",		'\x1c' },
> ++	{ "GS",			'\x1d' },
> ++	{ "IS3",		'\x1d' },
> ++	{ "RS",			'\x1e' },
> ++	{ "IS2",		'\x1e' },
> ++	{ "US",			'\x1f' },
> ++	{ "IS1",		'\x1f' },
> ++	{ "DEL",		'\x7f' },

What's going on with all these additions?
