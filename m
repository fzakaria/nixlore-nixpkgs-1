From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell-extension-clipboard-history / gnomeExtensions.clipboard-history does not work
Date: Mon, 30 Dec 2024 03:00:47 +0000
Message-ID: <368998.c2564976395@nixpkgs.nixlore.dev>
In-Reply-To: <368998@nixpkgs.nixlore.dev>
References: <368998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368998#issuecomment-2564976395
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello. Can you try enabling it in the Extensions app? 

You can also do it with dconf settings. See https://github.com/honnip/dotfiles/blob/73477ee1e98e93bd7a45296b24212cb9e3c76069/home/honnip/modules/desktop/gnome.nix#L38-L41


>hm, the [extensions.json](https://github.com/NixOS/nixpkgs/blob/634fd46801442d760e09493a794c4f15db2d0cbb/pkgs/desktops/gnome/extensions/extensions.json) appears to specify a version 45 (line 5006), but there's only a [44](https://github.com/SUPERCILEX/gnome-clipboard-history/blob/e84e26680d44e1de30e2cbbed9e01af80ddfc2ef/metadata.json#L3) upstream...

I'm not sure why, but extensions.gnome.org says it's 45
