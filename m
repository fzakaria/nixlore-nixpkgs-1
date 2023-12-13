From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update tmuxPlugins, en masse.
Date: Wed, 13 Dec 2023 14:05:06 +0000
Message-ID: <272954.r1779176626@nixpkgs.nixlore.dev>
In-Reply-To: <272954@nixpkgs.nixlore.dev>
References: <272954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272954#pullrequestreview-1779176626
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good!

Nothing important, but it would be nice if the updated packages could get an SRI hash.

There's also a somewhat new convention that unstable packages that are part of an earlier version tag should be versioned so that it mentions the latest stable release. Have a look at https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming. I've gone through and marked the ones I found.

Some of the commit messages are also a bit inconsistent, where most versions are labeled with `unstable-` prefixes, but others not.
