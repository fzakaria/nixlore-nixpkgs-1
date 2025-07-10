From: "keegandahm" <keegandahm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ability to change xserver package
Date: Thu, 10 Jul 2025 18:20:05 +0000
Message-ID: <419940.c3058470571@nixpkgs.nixlore.dev>
In-Reply-To: <419940@nixpkgs.nixlore.dev>
References: <419940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419940#issuecomment-3058470571
X-GitHub-Login: keegandahm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, just adding an `xorg.xserver.package` option would help users like myself, which does not involve packaging Xlibre.

I think this should be an available option, because I'm clearly not alone in wanting to use Xlibre. Adding it as an option doesn't force anybody to enable it if they don't want to. I also don't think it should be blocked on the off-chance someone might communicate with its maintainer. I've never once interacted with the maintainers of Xorg, Wayland, or i3, and I've certainly never interacted with the devs for packages I *don't* use.
