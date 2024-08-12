From: "geraldog" <geraldog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add aiosonic and onecache dependency
Date: Mon, 12 Aug 2024 22:48:00 +0000
Message-ID: <332808.c2285028051@nixpkgs.nixlore.dev>
In-Reply-To: <332808@nixpkgs.nixlore.dev>
References: <332808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332808#issuecomment-2285028051
X-GitHub-Login: geraldog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I tried your suggestion with enabling `__darwinAllowLocalNetworking = true;`. This works and allows to more test to run on `darwin`. So I'm fine adding this again 👍
> > 
> > 
> > Great to hear. I'm on Linux by the way and I don't think the tests that require local networking need to be disabled for Linux either - I'd guess local networking is enabled by default on Linux, it's just Darwin that needs that line to permit local networking.
> 
> Mmh, the tests had to be disabled on my system to not fail on NixOS (x86_64-linux)

Hmm, thank you for the information and for the guidance so far.
