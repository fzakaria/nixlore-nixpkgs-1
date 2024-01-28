From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamtk: 6.17 -> 6.18
Date: Sun, 28 Jan 2024 12:33:17 +0000
Message-ID: <284193.c1913581114@nixpkgs.nixlore.dev>
In-Reply-To: <284193@nixpkgs.nixlore.dev>
References: <284193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284193#issuecomment-1913581114
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @chewblacka re backport there is
> 
>     * Change default clamtk user directory to .config/clamtk (Github [qt: fix update to 4.8.3 #161](https://github.com/NixOS/nixpkgs/pull/161))
> 
> 
> would that be considered a breaking change ?

It shouldn't be a breaking change because it first checks if `~/.clamtk` already exists, in which case it defaults to that (for existing users). Otherwise if it doesn't exist (e.g. on a new install) it will default to `~/.config/clamtk` instead
