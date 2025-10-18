From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Sat, 18 Oct 2025 17:25:08 +0000
Message-ID: <421125.c3418678495@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3418678495
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (copied from Matrix):
> 
> I'm skeptical that this only happens for thunderbird-bin. I think there are plenty of packages where a src is not available on every platform. I assume that one can't read meta for these packages on other platforms now anymore. That seems quite bad.
> 
> (I did not really look into this PR, but _reading meta must be possible, even on unsupported platforms!_)

you can read thunderbird-bin.meta, but you can not read thunderbird-bin.meta.identifiers
