From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp: floorp sometimes crashes when navigating youtube
Date: Thu, 03 Jul 2025 13:31:41 +0000
Message-ID: <418473.c3032282461@nixpkgs.nixlore.dev>
In-Reply-To: <418473@nixpkgs.nixlore.dev>
References: <418473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418473#issuecomment-3032282461
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll see if I can actually reproduce it and send a PR doing the same. (Although the AUR package also disables rustc optimizations in the same commit from the looks of it, not splitting changes up properly - so who knows.)

Some user who had the problem previously now doesn't have it anymore (albeit through chaotic-aur, but I don't think they make any changes to the packages that they build): https://github.com/Floorp-Projects/Floorp/issues/1793#issuecomment-3030602368  https://github.com/chaotic-cx/pkgbuilds/commit/775d6da3f6e1357511f633e1e4e43d8d92329ed3

> Nope, we should not add _more_ browsers to nixpkgs. Browsers are at the same time one of the most security-relevant and heaviest packages to build. Maintaining such a package is also quite a lot of work and generally burns a lot of resources, both time and energy (maintainer- and environment-wise).

I agree. If you want to use any of those `rc` versions on NixOS, you should probably just either create a NUR package yourself or use `floorp-bin` from the AUR in a distrobox with the new download url. There's also a `firedragon` package at [chaotic nyx](https://www.nyx.chaotic.cx/), which is basically the same as floorp.
