From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/servers: remove licenses.gpl2
Date: Sun, 13 Oct 2024 20:43:29 +0000
Message-ID: <313931.c2409118597@nixpkgs.nixlore.dev>
In-Reply-To: <313931@nixpkgs.nixlore.dev>
References: <313931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313931#issuecomment-2409118597
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither this PR nor the commit has any explanation or documentation on why this was done. This is not good, because the reasoning might not have been correct here.

I assume that the `gpl2` license attr has been removed because it is deprecated at the SPDX side. [This is what's said behind the link associated to `lib.licenses.gpl2`.
But what this site also says is 

> Full name
> GNU General Public License v2.0 only

The substitution done here is sometimes `gpl2Plus`, sometimes `gpl2Only`. Did you do this manually after researching each individual package?

However, in the case of `percona-server` you were wrong, that one is gpl2Only.
