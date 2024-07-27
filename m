From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armcord: package from source
Date: Sat, 27 Jul 2024 05:06:11 +0000
Message-ID: <330251.r2203085657@nixpkgs.nixlore.dev>
In-Reply-To: <330251@nixpkgs.nixlore.dev>
References: <330251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330251#pullrequestreview-2203085657
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks to build and run just fine. I had one errant crash of the armcord/discord javascript code where it prompted me to reload, but I have been unable to replicate it since. All functionality I tested worked as expected.

Result of `nixpkgs-review pr 330251` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- armcord

Result of `nixpkgs-review pr 330251` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- armcord

Thanks for jumping on to help maintain as well.

Reviewed-by: wrmilling <wrmilling@users.noreply.github.com>
