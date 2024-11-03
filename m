From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Static version of `noto-cjk`
Date: Sun, 03 Nov 2024 00:11:31 +0000
Message-ID: <351244.c2453233997@nixpkgs.nixlore.dev>
In-Reply-To: <351244@nixpkgs.nixlore.dev>
References: <351244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351244#issuecomment-2453233997
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about doing that in the beginning, but in the end decided to do one thing at a time.

Implementation wise, would it be a good idea to fuse all `noto-cjk` packages into a meta package with aliases that flip flags at the top level?
