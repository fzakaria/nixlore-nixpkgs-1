From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fix unexpected nixpkgs data scheme breakage
Date: Sat, 09 Dec 2023 14:59:09 +0000
Message-ID: <272199.c1848432115@nixpkgs.nixlore.dev>
In-Reply-To: <272199@nixpkgs.nixlore.dev>
References: <272199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272199#issuecomment-1848432115
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am surprised that you are employing GDPR law towards that mean, your information was publicly available in the commit history.
> 

GDPR is exactly about making sure that information found _somewhere_ will _not_ be arbitrary used an different ways not expected and/or wanted by the person that published them. I'm not sure why `nixpkgs` explicitly refers to the GDPR (https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix#L52) if there is strong aversion within the maintainers against actually following it.

> If it's not possible for you to add your GitHub account which you are using to contribute, I'd advise considering contributing by sending patches via email to another contributor who can pick them up and removing yourself from maintainers as it makes it quite difficult to integrate you.
>

I'm surprised to see `nixpkgs` would want to make contributions harder for someone who likes to send in bugfixes etc.

When my entry was added, I explicitly stated that I want to keep control over how to contact me in context of maintainership. I received positive feedback about that and it was added. So it's surprising that there is now a rather strong urge to surpass what was consented to earlier.

I can offer an (also optional) Matrix handle if it helps.

> If this was an optional field, I can send the changes to make it mandatory and uniform.

I guess the people who decided about making everything apart from the name optional had their reasons for it, so why change it? It's not an improvement to increase dependence on GitHub, so it was a very reasonable decision to allow maintainership even for those who plan to move away from that platform.
