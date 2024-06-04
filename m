From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: init at 0.2.4
Date: Tue, 04 Jun 2024 03:26:14 +0000
Message-ID: <316248.c2146504049@nixpkgs.nixlore.dev>
In-Reply-To: <316248@nixpkgs.nixlore.dev>
References: <316248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316248#issuecomment-2146504049
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > v0.2.2 is out: https://github.com/open-webui/open-webui/releases/tag/v0.2.2
> 
> @TanvirOnGH There is a problem after `0.1.125`, which I am still unsure how to tackle, see: [#309567 (comment)](https://github.com/NixOS/nixpkgs/issues/309567#issuecomment-2123967724)
> 
> To be specific, they are fetching some dependencies in build-time: https://github.com/open-webui/open-webui/blob/be08dbf00d9ed894602f92955355eb2aa8374ec5/package.json#L7C13-L7C34

@TanvirOnGH I have disabled `pyotide` until we figure that out separately in a different PR: https://github.com/NixOS/nixpkgs/pull/316248/commits/39227d2a10f5432aefc509d709928d08fdd36a11

Now the package inits at `0.2.0`
