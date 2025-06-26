From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp: floorp sometimes crashes when navigating youtube
Date: Thu, 26 Jun 2025 15:18:56 +0000
Message-ID: <418473.c3008863921@nixpkgs.nixlore.dev>
In-Reply-To: <418473@nixpkgs.nixlore.dev>
References: <418473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418473#issuecomment-3008863921
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Upstream doesn't seem to really care about/support the 11.x branch anymore
> 
> We should add `floorp-beta`

Nope, we should not add _more_ browsers to nixpkgs. Browsers are at the same time one of the most security-relevant and heaviest packages to build. Maintaining such a package is also quite a lot of work and generally burns a lot of resources, both time and energy (maintainer- and environment-wise). 

See also [pkgs/README.md](./pkgs/README.md#:~:text=Packages%20typically%20used%20with%20untrusted%20data)

There is actually currently an effort to drop unmaintained browers from nixpkgs. Even dropping all browser forks too (which would include Floorp) is being discussed.
