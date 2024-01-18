From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] winePackages.{stable,unstable,staging}: * -> 9.0; winetricks: 20230212 -> 20240105
Date: Thu, 18 Jan 2024 23:39:05 +0000
Message-ID: <281905.c1899389159@nixpkgs.nixlore.dev>
In-Reply-To: <281905@nixpkgs.nixlore.dev>
References: <281905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281905#issuecomment-1899389159
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we want to act on
> 
> "The new WoW64 mode is not yet enabled by default. It can be enabled by passing the `--enable-archs=i386,x86_64` option to configure. This is expected to work for most applications, but there are still some limitations, in particular:
> 
>     * Lack of support for 16-bit code.
> 
>     * Reduced OpenGL performance and lack of ARB_buffer_storage extension"
>       support.

In my opinion, yes, it seems worth the tradeoffs.
