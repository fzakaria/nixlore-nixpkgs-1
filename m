From: "seanrmurphy" <seanrmurphy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Ogen package
Date: Tue, 23 Jul 2024 11:38:13 +0000
Message-ID: <299164.c2245000930@nixpkgs.nixlore.dev>
In-Reply-To: <299164@nixpkgs.nixlore.dev>
References: <299164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299164#issuecomment-2245000930
X-GitHub-Login: seanrmurphy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @dz0ny - thanks for moving this forward!

Looks like you're not listed as a maintainer in `maintainer-list.nix` so I guess you haven't been through this before. (I'm still pretty new here also tbh).

For this to be approved, it will need to comprise exactly 2 commits, one which adds you to the maintainers list (assuming you're willing to take responsibility for maintaining this package) and one for the introduction of the package itself.

The comments of @liff also need to be addressed - the metadata needs to be complete and the package file needs to be put in `pkgs/by-name/og/ogen`.

I'm happy to help out here if required - just lemme know.
