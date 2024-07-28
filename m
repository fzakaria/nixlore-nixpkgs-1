From: "werner291" <werner291@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing icons in Gajim
Date: Sun, 28 Jul 2024 07:52:57 +0000
Message-ID: <330506.c2254382133@nixpkgs.nixlore.dev>
In-Reply-To: <330506@nixpkgs.nixlore.dev>
References: <330506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330506#issuecomment-2254382133
X-GitHub-Login: werner291
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed it to `env.GTK_UPDATE_ICON_CACHE = "${pkgs.gtk3}/bin/gtk-update-icon-cache --ignore-theme-index";`

Icons do not show up either.

Not sure what to do at this point; I need someone who knows gtk better, I'm just throwing stuff at the wall to see what sticks.
