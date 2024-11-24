From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] retroarch: refactor
Date: Sun, 24 Nov 2024 18:20:48 +0000
Message-ID: <358405.c2496154307@nixpkgs.nixlore.dev>
In-Reply-To: <358405@nixpkgs.nixlore.dev>
References: <358405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358405#issuecomment-2496154307
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The reason for this is because when you open a content and close it
> > (using `F1` -> `Close content`), RetroArch will reload the configs but
> > will ignore `--appendconfig`. This definitely looks like a bug, but
> > hardcoding the values works.
> 
> Submit issue upstream and link back here?

It could be an issue with our wrapper or something else we do though, this is why I prefer to not report it right now.

If I can reproduce this with vanilla RetroArch I could report it, but unless someone is willing to do the report I don't have time right now.
