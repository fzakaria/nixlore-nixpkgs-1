From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsi686Linux.vpl-gpu-rt
Date: Fri, 29 Nov 2024 03:05:59 +0000
Message-ID: <359086.c2507011961@nixpkgs.nixlore.dev>
In-Reply-To: <359086@nixpkgs.nixlore.dev>
References: <359086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359086#issuecomment-2507011961
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am really not sure, what is
> - Linux x86-64 fully supported
> - Linux x86 _**only build**_

supposed to mean (emphasis mine). Maybe they are talking about cross-compilation (x86 -> x86-64) or something?

Either way, I personally don't really have a need for it on non-64-bit. So I would be satisfied if it were marked as broken. Or maybe it would be better to have its `meta.platform` adjusted to indicate that only x86-64 is supported (iirc, "broken" means "temporarily broken", not "unsupported").
