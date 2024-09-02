From: "Green-D-683" <Green-D-683@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: galaxy-buds-client runtime error
Date: Mon, 02 Sep 2024 20:44:02 +0000
Message-ID: <306671.c2325286361@nixpkgs.nixlore.dev>
In-Reply-To: <306671@nixpkgs.nixlore.dev>
References: <306671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306671#issuecomment-2325286361
X-GitHub-Login: Green-D-683
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also experiencing the titular issue. 

I've done a little research and according to [stackoverflow](https://stackoverflow.com/questions/75415086/unable-to-load-shared-library-libskiasharp-or-one-of-its-dependencies-on-linux) it may be able to be fixed by using `SkiaSharp.NativeAssets.Linux.NoDependencies` instead of `SkiaSharp.NativeAssets.Linux`. I know practically nothing about C# development, so I'm not confident testing this, but I thought I'd link this here in case it ends up helping you?
