From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: fix cross-compilation to aarch64
Date: Fri, 09 Aug 2024 22:05:22 +0000
Message-ID: <333539.c2278810979@nixpkgs.nixlore.dev>
In-Reply-To: <333539@nixpkgs.nixlore.dev>
References: <333539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333539#issuecomment-2278810979
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Causes 10 rebuilds on `x86_64linux`. Is it small enough for `staging-next` or should I spend time splitting it out to a separate condition?
> 
> ```
> $ ./maintainers/scripts/rebuild-amount.sh HEAD^
> 
>       1 release-checks
>    5545 x86_64-darwin
>   10715 x86_64-linux
> ```

Made the addition cross-conditional. Should not cause rebuilds.
