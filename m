From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: jemalloc
Date: Wed, 26 Feb 2025 11:03:56 +0000
Message-ID: <380852.c2684639696@nixpkgs.nixlore.dev>
In-Reply-To: <380852@nixpkgs.nixlore.dev>
References: <380852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380852#issuecomment-2684639696
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is particularly relevant because jemalloc ends up in the minimal installation ISO.

I'm mostly asking out of interest: the motivation here is most notably a reproducible minimal ISO?

While jemalloc is sufficiently small to just turn off parallelism, there are quite a lot of packages where I'd have strong reservations to do that.
