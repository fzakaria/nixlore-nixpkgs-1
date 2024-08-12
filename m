From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add aiosonic and onecache dependency
Date: Mon, 12 Aug 2024 20:48:34 +0000
Message-ID: <332808.c2284880701@nixpkgs.nixlore.dev>
In-Reply-To: <332808@nixpkgs.nixlore.dev>
References: <332808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332808#issuecomment-2284880701
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I tried your suggestion with enabling `__darwinAllowLocalNetworking = true;`. This works and allows to more test to run on `darwin`. So I'm fine adding this again 👍
> 
> 
> 
> Great to hear. I'm on Linux by the way and I don't think the tests that require local networking need to be disabled for Linux either - I'd guess local networking is enabled by default on Linux, it's just Darwin that needs that line to permit local networking.

Mmh, the tests had to be disabled on my system to not fail on NixOS (x86_64-linux)
