From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: mingw support bugfix
Date: Fri, 16 Feb 2024 17:18:37 +0000
Message-ID: <288688.c1948936038@nixpkgs.nixlore.dev>
In-Reply-To: <288688@nixpkgs.nixlore.dev>
References: <288688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288688#issuecomment-1948936038
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd prefer the other way round:
> 
> https://github.com/NixOS/nixpkgs/blob/924ed9959f6fb42869744b52f39e3b4420156915/pkgs/tools/compression/lz4/default.nix#L48-L52

I think I would be okay linking the dlls in the bin directory to dll. Not sure why the example you showed moves the dll to lib and then links to bin.
