From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miru: rename to hayase, 5.5.10 -> 6.3.9, license change
Date: Mon, 30 Jun 2025 16:12:05 +0000
Message-ID: <416897.c3019807937@nixpkgs.nixlore.dev>
In-Reply-To: <416897@nixpkgs.nixlore.dev>
References: <416897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416897#issuecomment-3019807937
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest update `6.4.7` seems to be hosted on https://github.com/hayase-app/ui instead of the main repo, there isnt any source code in the new repo so it is a bit iffy on whether this is the same miru or something different, when someone asked in issues the maintainer had an interesting reply, might be worth just building from source. but if we cant build from source still due to lacking build docs we should switch to the new "release" repo as the AUR package has done

https://github.com/hayase-app/ui/issues/1
https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=miru-bin
