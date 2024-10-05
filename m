From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pynvml: 11.5.0 -> 11.5.3
Date: Sat, 05 Oct 2024 20:31:50 +0000
Message-ID: <346649.c2395190096@nixpkgs.nixlore.dev>
In-Reply-To: <346649@nixpkgs.nixlore.dev>
References: <346649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346649#issuecomment-2395190096
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > LGTM, although I understand removing lower bounds corresponding to obsolete Python versions is controversial.
> 
> Indeed, this is a bit controversial. As the maintainer of this package you definitely have the final word on this.

It doesn't really matter to me, especially since I guess this package will probably be deprecated in favour of the `nvidia-ml-py` soon anyway.
