From: "jdev082" <jdev082@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] junest: init at 7.4.8
Date: Thu, 25 Apr 2024 21:23:57 +0000
Message-ID: <306644.c2078199776@nixpkgs.nixlore.dev>
In-Reply-To: <306644@nixpkgs.nixlore.dev>
References: <306644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306644#issuecomment-2078199776
X-GitHub-Login: jdev082
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions
> 
> > When adding yourself as maintainer in the same pull request, make a separate commit with the message maintainers: add . Add the commit before those making changes to the package or module. See [Nixpkgs Maintainers](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) for details.
> 
> also, version in commit needs to match version of derivation ( drop 'v')

Fixed! I renamed the commit. Since the PR has been made already, would splitting the commits still be possible?
