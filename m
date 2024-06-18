From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pantum-driver
Date: Tue, 18 Jun 2024 18:30:56 +0000
Message-ID: <319347.c2176719834@nixpkgs.nixlore.dev>
In-Reply-To: <319347@nixpkgs.nixlore.dev>
References: <319347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319347#issuecomment-2176719834
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like we can follow [pantum-driver AUR](https://aur.archlinux.org/packages/pantum-driver) way of doing things by downloading from [github release](https://github.com/ArticExploit/pantum-driver/releases/tag/1.1.123), it's breaking copyright of manufacturer by redistributing but it's should be more reliable that manufacturer's website.

As pointed out in previous comments it's possible to download archive by manipulating with headers and user agent of curl, but i am not sure if it's possible to apply those options to `pkgs.fetchurl` function.
