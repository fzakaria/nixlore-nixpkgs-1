From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar-lyric: init at 0.10.0
Date: Thu, 03 Jul 2025 18:14:04 +0000
Message-ID: <422096.c3033143927@nixpkgs.nixlore.dev>
In-Reply-To: <422096@nixpkgs.nixlore.dev>
References: <422096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422096#issuecomment-3033143927
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This software may not be maintained for many years like waybar-mpris and it should not be added

I don't think this is something that you can tell in advance. It's clearly not entirely new software and it has a git history of a few months.

That being said our [contribution guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package) say this:

> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories.

Now it says 5 people and the repo has 6 stars, not sure what that means ;)

It *is* packaged in the AUR: https://aur.archlinux.org/packages/waybar-lyric-git

This is certainly not a clear-cut yes or no case, but I don't think we should outright reject it.
