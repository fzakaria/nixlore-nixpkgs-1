From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-mapnik: mark broken
Date: Thu, 28 Nov 2024 12:15:15 +0000
Message-ID: <355713.c2505982072@nixpkgs.nixlore.dev>
In-Reply-To: <355713@nixpkgs.nixlore.dev>
References: <355713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355713#issuecomment-2505982072
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also think we should mark this as broken:
> 
> * upstream is currently undergoing a big rewrite, at least in the build process
> * they don't give us a clear release compatible with the current mapnik version in nixpkgs. We are doing guessworks.
> 
> I've tried fixing it, but didn't manage to, probably because I don't have the correct commit. As I'm not using it either, I won't be spending more time on this. For those interested, [here is my wip](https://github.com/autra/nixpkgs/tree/fix_python_mapnik).
> 
> I think we can also add the geospatial team as maintainers. If someone fixes it, they'd have someone to ping for the review.

Thanks for investigating. I agree with you .
