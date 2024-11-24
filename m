From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] retroarch: refactor
Date: Sun, 24 Nov 2024 21:57:45 +0000
Message-ID: <358405.c2496255128@nixpkgs.nixlore.dev>
In-Reply-To: <358405@nixpkgs.nixlore.dev>
References: <358405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358405#issuecomment-2496255128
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

Actually testing this it doesn't solve the issue. Let me drop this commit because otherwise this complicates the derivation for no good reason.
