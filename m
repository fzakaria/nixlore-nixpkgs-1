From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: enable cross compilation
Date: Mon, 05 Feb 2024 14:37:33 +0000
Message-ID: <286473.c1927148749@nixpkgs.nixlore.dev>
In-Reply-To: <286473@nixpkgs.nixlore.dev>
References: <286473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286473#issuecomment-1927148749
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed:
```
> CMake Error: Unknown argument --disable-shared
```
I also see this error on nixos-unstable, though, so this seems separate.
