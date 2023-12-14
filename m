From: "judemille" <judemille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update tmuxPlugins, en masse.
Date: Thu, 14 Dec 2023 01:33:28 +0000
Message-ID: <272954.c1854961798@nixpkgs.nixlore.dev>
In-Reply-To: <272954@nixpkgs.nixlore.dev>
References: <272954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272954#issuecomment-1854961798
X-GitHub-Login: judemille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4 
> Nothing important, but it would be nice if the updated packages could get an SRI hash.

I'll see if I can do that in a way that doesn't require me to update by hand.

> There's also a somewhat new convention that unstable packages that are part of an earlier version tag should be versioned so that it mentions the latest stable release. Have a look at https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming. I've gone through and marked the ones I found.

I'll incorporate those changes.

> Some of the commit messages are also a bit inconsistent, where most versions are labeled with `unstable-` prefixes, but others not.

With the current version of the Git history (after my goofy rebasing), the versions mentioned in the commit messages should be accurate to the versions inside the Nix files.
