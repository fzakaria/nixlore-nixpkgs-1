From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.meta.licensesSpdx: mapping from SPDX ID to compatible licenses
Date: Sun, 25 Aug 2024 13:02:17 +0000
Message-ID: <333953.c2308827097@nixpkgs.nixlore.dev>
In-Reply-To: <333953@nixpkgs.nixlore.dev>
References: <333953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333953#issuecomment-2308827097
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh only just saw this now. I do wonder about that, because I'm now thinking that we could have a function like `lib.attrsets.{get,has}AttrCaseInsensitive`, which would be way more composable. The attribute set would have to be the first argument to enable it to be efficient though.

I'm very much in favor of this, but wouldn't it almost be better to integrate it into Nix(CPP) itself? I'd venture to guess it fits the bill for a `builtin`.

> - Expose `lib.licensesSpdx`

oh, crap. Did I forgot to actually make it usable? .... either way, thanks for the cleanup! I don't know if there's anything left to do or discuss, other than perhaps for other people to review it, but I'll take the PR out of draft mode nonetheless. :)
