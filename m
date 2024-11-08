From: "zackattackz" <zackattackz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deprecate pkgs.light?
Date: Fri, 08 Nov 2024 21:13:55 +0000
Message-ID: <354405.c2465759742@nixpkgs.nixlore.dev>
In-Reply-To: <354405@nixpkgs.nixlore.dev>
References: <354405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354405#issuecomment-2465759742
X-GitHub-Login: zackattackz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also the `programs.light` nixos setting to consider. I actually only found out about this program because `xbacklight` wasn't working for me, and `programs.light` is the only thing that comes up when you [search for "backlight" on nix options search](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=backlight).

So anyone following a similar path as me is going to start using `light`, and it's probably best they don't start using it unless the situation changes.
