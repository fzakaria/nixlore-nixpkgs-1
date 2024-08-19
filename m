From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Mon, 19 Aug 2024 13:21:30 +0000
Message-ID: <335625.c2296566483@nixpkgs.nixlore.dev>
In-Reply-To: <335625@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#issuecomment-2296566483
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hyprland supports reading configurations from `/etc/xdg/hypr` (and I'll soon add support for XDG_CONFIG_DIRS), so it's just a matter of adding that functionality to the module.

However, this only works if there is no configuration in `$XDG_CONFIG_HOME/hypr` or `$HOME/.config/hypr`.
