From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Mon, 19 Aug 2024 13:48:31 +0000
Message-ID: <335625.c2296626532@nixpkgs.nixlore.dev>
In-Reply-To: <335625@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#issuecomment-2296626532
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, this only works if there is no configuration in `$XDG_CONFIG_HOME/hypr` or `$HOME/.config/hypr`.

Perhaps the configurations can be merged when starting the WM? I don't see anyone actually declaring their whole configuration in `/etc/xdg/hypr`, I think we can repurpose it to apply special customisation on the distro side.
