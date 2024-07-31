From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PySide6 rebuilds Qt WebEngine
Date: Wed, 31 Jul 2024 01:05:52 +0000
Message-ID: <330736.c2259442999@nixpkgs.nixlore.dev>
In-Reply-To: <330736@nixpkgs.nixlore.dev>
References: <330736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330736#issuecomment-2259442999
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On https://github.com/NixOS/nixpkgs/pull/247618 you can see that before I had made the `qt6` change, I had seen build failures for `python311Packages.pyside6` while `python310Packages.pyside6` built fine. I then found that in the 3.11 case, some propagated build inputs were missing from `PYTHONPATH`. (See [this Discourse thread](https://discourse.nixos.org/t/pythonpath-missing-dependencies-for-3-11-build/31620).) To be honest, I don't fully understand all the implications of this change. Sorry I can't be more help.
