From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Mon, 19 Aug 2024 12:05:33 +0000
Message-ID: <335625.c2296414172@nixpkgs.nixlore.dev>
In-Reply-To: <335625@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#issuecomment-2296414172
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So for Hyprland, a `exec-once = uwsm finalize` should work in Hyprland config.

@fufexan on the Hyprland side, it would really be nice if distros could configure basic config like these by putting them in `/etc`.

https://github.com/NixOS/nixpkgs/blob/c3aa7b8938b17aebd2deecf7be0636000d62a2b9/nixos/modules/programs/wayland/sway.nix#L122-L126

This would allow distros to impose their own settings, if needed.

I suppose Home Manager does have the option for generating Hyprland config in `.config/hypr` but on the NixOS side, we don't have much option.
