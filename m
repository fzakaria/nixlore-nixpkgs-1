From: "harry-xm" <harry-xm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numbat: unbreak on darwin
Date: Sat, 21 Dec 2024 16:38:54 +0000
Message-ID: <366999.c2558169348@nixpkgs.nixlore.dev>
In-Reply-To: <366999@nixpkgs.nixlore.dev>
References: <366999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366999#issuecomment-2558169348
X-GitHub-Login: harry-xm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Tests pass on macOS (arm64).
> 
> What about x86_64? I think you can can do that on arm64 macs thanks to rosetta?

I don't have a x86_64 macOS environment at hand, so I could not test that.

Rosetta is not involved. I have a binary natively compiled for arm64 from `nix-build --attr pkgs.numbat` and ran the `.passthru.tests` test.

```
/nix/store/52kw78hgyws3ndmik1hd9n7by6na9qzw-numbat-1.14.0/bin/numbat: Mach-O 64-bit executable arm64
```
