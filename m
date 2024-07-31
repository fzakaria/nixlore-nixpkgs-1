From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PySide6 rebuilds Qt WebEngine
Date: Wed, 31 Jul 2024 01:35:08 +0000
Message-ID: <330736.c2259466140@nixpkgs.nixlore.dev>
In-Reply-To: <330736@nixpkgs.nixlore.dev>
References: <330736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330736#issuecomment-2259466140
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On #247618 you can see that before I had made the `qt6` change, I had seen build failures for `python311Packages.pyside6` while `python310Packages.pyside6` built fine.

Doesn't seem to be an issue now

> I then found that in the 3.11 case, some propagated build inputs were missing from `PYTHONPATH`. (See [this Discourse thread](https://discourse.nixos.org/t/pythonpath-missing-dependencies-for-3-11-build/31620).)

Some are still missing (namely `libselinux`), but at least the python version matches for the rest.
