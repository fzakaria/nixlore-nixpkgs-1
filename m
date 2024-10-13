From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcre2: man pages like `pcre2syntax` are not installed
Date: Sun, 13 Oct 2024 07:13:00 +0000
Message-ID: <348167.c2408856421@nixpkgs.nixlore.dev>
In-Reply-To: <348167@nixpkgs.nixlore.dev>
References: <348167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348167#issuecomment-2408856421
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-locate is definitely what I'd recommend. Otherwise https://search.nixos.org/packages?channel=24.05&show=pcre2&from=0&size=50&sort=relevance&type=packages&query=pcre2 shows that the devdocs output exists in general.

But also according to https://nixos.org/manual/nixpkgs/stable/#outputdevman devdoc is the wrong place for man3 these days. I'll reopen and let the maintainers of that package decide if they want to move or not.
