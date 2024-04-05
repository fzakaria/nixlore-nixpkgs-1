From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox does not use dbus notifications under wayland
Date: Fri, 05 Apr 2024 06:54:47 +0000
Message-ID: <301362.c2039085241@nixpkgs.nixlore.dev>
In-Reply-To: <301362@nixpkgs.nixlore.dev>
References: <301362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301362#issuecomment-2039085241
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

anyways, none of that is required, all you need to do is put `exec mako` in your sway config (i also did `ln -s --no-dereference $PWD/.nix-profile/share/dbus-1 .local/share/dbus-1`, but i doubt that is required or even does anything)
