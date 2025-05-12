From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skorch: disable broken tests
Date: Mon, 12 May 2025 18:51:35 +0000
Message-ID: <405978.c2873664699@nixpkgs.nixlore.dev>
In-Reply-To: <405978@nixpkgs.nixlore.dev>
References: <405978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405978#issuecomment-2873664699
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This package also fails on x86_64-linux, [here is the latest hydra attempt](https://hydra.nixos.org/build/296425507)
> 
> I tested this package by making your new darwin only `disabledTestPaths` and `disabledTests` to disable these tests on every architecture and it builded the package successfully. If you can simply move these like me that would be awesome.

Thank you for noticing that. New update coming in a moment.
