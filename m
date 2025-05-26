From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `smplayer` and `vlc` do not run under GNOME Wayland
Date: Mon, 26 May 2025 03:40:01 +0000
Message-ID: <313695.c2908427292@nixpkgs.nixlore.dev>
In-Reply-To: <313695@nixpkgs.nixlore.dev>
References: <313695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313695#issuecomment-2908427292
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know... really late, but I did finally give Gnome 3 another try this week, and stumbled upon the same issue again. And indeed, `picon` was the culprit! Thnaks @Quaqqer for pointing in the right direction. For now I just uninstalled it, but do you know a way to stop it from configuring itself in `xdg/autostart` without uninstalling it?
