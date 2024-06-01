From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sat, 01 Jun 2024 15:47:03 +0000
Message-ID: <294504.c2143493268@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2143493268
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If we can figure out the darwin LTO problem before we come to an agreement about the best way forward for a libpq package, then I might just split this part off into a separate PR. The splitting of outputs seems to be uncontroversial - and once we have sorted this out, I'd like to focus on building with meson.
> 
> Fully agree. I don't want this effort to be blocked by `libpq`, and the `postgresql.lib` separation is a big improvement.

I took the `libpq` related changes out of this PR for the moment.
