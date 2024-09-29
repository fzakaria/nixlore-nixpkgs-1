From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gmt: 6.4.0 -> 6.5.0
Date: Sun, 29 Sep 2024 16:38:52 +0000
Message-ID: <340707.c2381420644@nixpkgs.nixlore.dev>
In-Reply-To: <340707@nixpkgs.nixlore.dev>
References: <340707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340707#issuecomment-2381420644
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for example Ifcopenshell.

Yes this is a particular example where unfortunately the automatic updaters fail to detect the version scheme there:

https://github.com/NixOS/nixpkgs/blob/7b067a12a807aa58ac65d397f15db7cd4af8316e/pkgs/development/python-modules/ifcopenshell/default.nix#L21-L27

See also: https://github.com/Mic92/nix-update/issues/9#issuecomment-1058215873 . For such packages, it seems currently unavoidable to explicitly specify an automatic updating method.

> Ah no, it's just a broken package that popped up when trying to update geos (which one on the dependencies of gmt), sorry!

OK I see. Do you approve the changes? I don't expect the maintainers to respond, as they don't seem to care that their package was broken for more then a month.
