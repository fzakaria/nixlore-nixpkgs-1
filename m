From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use vim instead of nano
Date: Fri, 15 Mar 2024 13:10:50 +0000
Message-ID: <296088.c1999634196@nixpkgs.nixlore.dev>
In-Reply-To: <296088@nixpkgs.nixlore.dev>
References: <296088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296088#issuecomment-1999634196
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Besides, plenty of distros ship _both_ vim and nano by default — I don't quite understand why we couldn't just do that

The reason is that we are reluctant to increase the size of our installer images.

Our installation guide could instead tell users how to get their favorite editor via `nix-shell` (or comparable tools). Personally I roll with `nix-shell -p helix nil`, providing me with instant LSP support in new installs, which is refreshing.
