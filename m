From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rstudio: build as electron app, add darwin support
Date: Fri, 21 Feb 2025 14:20:57 +0000
Message-ID: <362637.c2674678805@nixpkgs.nixlore.dev>
In-Reply-To: <362637@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637#issuecomment-2674678805
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you try running the R repl with `/usr/bin/arch -arm64 /path/to/R/bin/R` does it still find the correct libs?

this is what I’m getting

```
macbruno@MacBookAir bin % pwd
/nix/store/yi63qpgraylsrn2za7f15za1fxj9y9wd-R-4.4.2/bin
macbruno@MacBookAir bin % /usr/bin/arch ./R
arch: Can't find any plists for R
```
