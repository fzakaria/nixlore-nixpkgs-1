From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: gpsd (socket path)
Date: Fri, 28 Mar 2025 13:28:36 +0000
Message-ID: <393480.c2761368665@nixpkgs.nixlore.dev>
In-Reply-To: <393480@nixpkgs.nixlore.dev>
References: <393480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393480#issuecomment-2761368665
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi [@raboof](https://github.com/raboof) so I started investigating this

Great!

> when I run the command to build (`nix-build '<nixpkgs>' -A gpsd && nix-build '<nixpkgs>' -A gpsd --check --keep-failed`), it succeed and there are no errors in the logs similar to the one described above.

That's an interesting data point. Do you know on what nixpkgs version (commit) you are?

> Does that mean this is reproducible?

Unfortunately, no: a build is reproducible when it 'always' produces the same result. If you build a package twice and you don't get the same result, you know the package is not reproducible. If you build a package twice and you do get the same result, that's not enough to say that the package is reproducible: just that you didn't observe the unreproducibility.
