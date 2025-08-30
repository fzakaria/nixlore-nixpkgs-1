From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.dolphin: File associations do not work on window managers other than Plasma 6
Date: Sat, 30 Aug 2025 16:48:59 +0000
Message-ID: <409986.c3239398130@nixpkgs.nixlore.dev>
In-Reply-To: <409986@nixpkgs.nixlore.dev>
References: <409986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409986#issuecomment-3239398130
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try prepending ``"${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu"`` to `XDG_CONFIG_DIRS` and if that works for you PR it, please?
