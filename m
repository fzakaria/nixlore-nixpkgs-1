From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] catspeak: init at 0.4.0
Date: Fri, 30 May 2025 22:06:03 +0000
Message-ID: <404932.c2923600571@nixpkgs.nixlore.dev>
In-Reply-To: <404932@nixpkgs.nixlore.dev>
References: <404932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404932#issuecomment-2923600571
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SchweGELBin This is probably suitable for the NUR: https://github.com/nix-community/NUR?tab=readme-ov-file#contribution-guidelines. You won't get hydra to build your software that way, but at least your nix expression could live somewhere central.

You could also let [garnix](https://garnix.io/pricing) build and cache your software. Their free tier is super generous. That way your users would never need to compile the rust themselves.

If you'd want to maintain some more widely used software, I'd recommend taking a look at [the packaging requests](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen%20label%3A%220.kind%3A%20packaging%20request%22%20comments%3A%3C3%20-label%3A%222.status%3A%20stale%22) and [repology with some smart filtering](https://repology.org/projects/?search=&maintainer=&category=&inrepo=homebrew&notinrepo=nix_unstable&repos=&families=6-&repos_newest=&families_newest=&newest=on). But ideally it's software you've been using already of course
