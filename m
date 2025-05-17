From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python`: `postFixup` hook setting `_PYTHON_HOST_PLATFORM` conflicts with Maturin cross-compilation.
Date: Sat, 17 May 2025 10:51:22 +0000
Message-ID: <406020.c2888292102@nixpkgs.nixlore.dev>
In-Reply-To: <406020@nixpkgs.nixlore.dev>
References: <406020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406020#issuecomment-2888292102
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Notify maintainers
> 
> [@alyssais](https://github.com/alyssais)

I'm no maintainer here — all I did was move that code around and make sure that the triple it set was the correct one on obscure platforms. The code was originally added in https://github.com/NixOS/nixpkgs/pull/98915, and I don't really understand what it's trying to do.
