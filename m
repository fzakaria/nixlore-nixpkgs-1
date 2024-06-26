From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: go-1.22.4 with [Musl]
Date: Wed, 26 Jun 2024 22:38:39 +0000
Message-ID: <322760.c2192733355@nixpkgs.nixlore.dev>
In-Reply-To: <322760@nixpkgs.nixlore.dev>
References: <322760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322760#issuecomment-2192733355
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How can I check the failing attribute?

this is a bit guesswork if you have not added the failing package directly to your system (like if you put `environment.systemPackages = [ pkgs.xyz ];` and then this package failed to build, the reproducer instructions are 'build pkgsMusl.xyz`. you can try using search.nixos.org/packages to find the attribute name but you still need to verify it. e.g. if your build log says "firefox-esr-115.0-unwrapped failed to build", then you can search for firefox-esr in search.nixos.org and you will find a package with the attribute name [firefox-esr-115-unwrapped](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=firefox)
