From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/icons: add `fallbackThemes` option
Date: Sun, 29 Sep 2024 06:39:16 +0000
Message-ID: <345057.c2381131460@nixpkgs.nixlore.dev>
In-Reply-To: <345057@nixpkgs.nixlore.dev>
References: <345057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345057#issuecomment-2381131460
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk4 seem to do a very funny thing (gtk3 is ok as it uses libwayland-cursor)
https://gitlab.gnome.org/GNOME/gtk/-/blob/main/gdk/wayland/gdkdisplay-wayland.c#L1135
