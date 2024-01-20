From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-staging: enable wayland driver build by default
Date: Sat, 20 Jan 2024 15:44:01 +0000
Message-ID: <282290.c1902140125@nixpkgs.nixlore.dev>
In-Reply-To: <282290@nixpkgs.nixlore.dev>
References: <282290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282290#issuecomment-1902140125
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why only on staging?

I missed the fact that `unstable` is also past `8.4`. Added `winePackages.unstable` to the list as well.

> Even stable is going to support it, once it's updated to 9.0. See #281905.

One of the options would be to wait for that PR to be merged first and enable `wayland` there as well (or for all `wine` packages).

Another option is to merge this PR as is and extend it once stable updates.
