From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Sun, 25 May 2025 06:00:53 +0000
Message-ID: <384691.c2907631555@nixpkgs.nixlore.dev>
In-Reply-To: <384691@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#issuecomment-2907631555
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 1 package failed to build:
> 
> > ioq3-scion
> 
> 
> 
> Not sure why that is listed anyway. It only supports Linux platforms as far as I can see.

I think, it is not marked as not supported on Mac, because it was never built for Mac in the past, due to mumble not supporting Darwin.
