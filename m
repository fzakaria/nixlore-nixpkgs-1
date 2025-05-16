From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [python3Packages.]uv: Remove dependencies on `cmake` and `pkg-config`
Date: Fri, 16 May 2025 18:17:07 +0000
Message-ID: <407665.c2887394261@nixpkgs.nixlore.dev>
In-Reply-To: <407665@nixpkgs.nixlore.dev>
References: <407665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407665#issuecomment-2887394261
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When adding yourself as maintainer in the same pull request, make a separate commit with the message maintainers: add \<handle\>.
> Add the commit before those making changes to the package or module. See [Nixpkgs Maintainers](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) for details.

@Prince213 I believe the convention you are referring to is about adding oneself to the maintainer-list.nix, then adding the new handle to the maintainers list of a package.
The commit conventions clue in on this by requiring a `maintainers:` prefix, and not specifying the package at all, which would be wrong here.
