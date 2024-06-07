From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Treewide cleanup meta description
Date: Fri, 07 Jun 2024 16:13:12 +0000
Message-ID: <317959.c2155141792@nixpkgs.nixlore.dev>
In-Reply-To: <317959@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959#issuecomment-2155141792
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't agree more, @K900! 💯 

The commands that were used targeted _any_ files that matched the `meta.description`-regexes, instead of only targeted files ending in `\.nix` (for details see the commit messages). That included patches and json files, the latter possibly being used for dependencies, both of which could explain the rebuilds.
I went ahead and removed the unintentional changes to non-nix files from this PR. Let's see what ofborg has to say about this.

❓ Will ofborg update the labels accordingly or has this PR now been tainted with the mass-rebuild tags?
