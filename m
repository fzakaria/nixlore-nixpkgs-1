From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Sat, 13 Apr 2024 04:23:26 +0000
Message-ID: <299409.c2053389329@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#issuecomment-2053389329
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So this is the line in `default.nix` that is causing the manuals to fail to build. If I remove it, it builds.
> 
> ```
>   - [`lib.network.ipv4.fromCidrString`](#function-library-lib.network.ipv4.fromCidrString):
> ```
> 
> I think it is because it the `fromCidrString` doc comment is not rendering. But I have no idea why... 🙃

I may have found out why -> https://matrix.to/#/!avYyleMexqjFHoqrME:nixos.org/$L7FoTeNQhJOOeZRdrv-kWY4IEe2_FBALlI7f8BX2qOw?via=nixos.org&via=matrix.org&via=nixos.dev

It seems at the moment, function references can't be nested.
