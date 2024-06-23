From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isa-l: fix darwin aarch64 build
Date: Sun, 23 Jun 2024 23:18:49 +0000
Message-ID: <321482.c2185355509@nixpkgs.nixlore.dev>
In-Reply-To: <321482@nixpkgs.nixlore.dev>
References: <321482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321482#issuecomment-2185355509
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 321482` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 
> 12 packages failed to build:
> * python311Packages.aiohttp-fast-zlib
> * python311Packages.aiohttp-fast-zlib.dist
> * python311Packages.aiohttp-isal
> * python311Packages.aiohttp-isal.dist
> * python311Packages.isal
> * python311Packages.isal.dist
> * python312Packages.aiohttp-fast-zlib
> * python312Packages.aiohttp-fast-zlib.dist
> * python312Packages.aiohttp-isal
> * python312Packages.aiohttp-isal.dist
> * python312Packages.isal

What's the issue with the ISA-L python bindings on aarch64-darwin?
