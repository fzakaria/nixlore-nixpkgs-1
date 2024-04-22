From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Euro symbol not displayed on console (consider adding console.keyMapToggle)
Date: Mon, 22 Apr 2024 17:32:37 +0000
Message-ID: <301419.c2070354768@nixpkgs.nixlore.dev>
In-Reply-To: <301419@nixpkgs.nixlore.dev>
References: <301419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301419#issuecomment-2070354768
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In classic Linux distribution (as Arch Linux) it is possible to set option KEYMAP_TOGGLE to "euro2" but this option doesn't exists in [console](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=console).

Of course it does: `console.keyMap = "euro2"`.

> This configuration can be done with localectl set-keymap too but this is not allowed on Nixos.

I have no idea what `localectl set-keymap` is supposed to do. In any case, you don't need systemd to do that.
If you want to quickly change the keymap just do `sudo loadkeys euro2`.
