From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update netsurf.browser and netsurf.lib*, fix on darwin
Date: Sat, 10 Feb 2024 00:06:36 +0000
Message-ID: <285118.c1936757356@nixpkgs.nixlore.dev>
In-Reply-To: <285118@nixpkgs.nixlore.dev>
References: <285118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285118#issuecomment-1936757356
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably drop libnsgif from `withBackends` in imv? I don't see a patch for https://bugs.gentoo.org/922496 in other distros, most of them just pass `-Dlibnsgif=disabled`.

Also, toppler isn't a regression of this PR. It already fails on master.
