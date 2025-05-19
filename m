From: "Rishabh5321" <Rishabh5321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] better-control: init at 6.11.6
Date: Mon, 19 May 2025 06:17:56 +0000
Message-ID: <408413.rc2094915403@nixpkgs.nixlore.dev>
In-Reply-To: <408413.rc2094559778@nixpkgs.nixlore.dev>
References: <408413@nixpkgs.nixlore.dev> <408413.rc2094559778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408413#discussion_r2094915403
X-GitHub-Login: Rishabh5321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-control/package.nix b/pkgs/by-name/be/better-control/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    bluez
> +    pipewire
> +    brightnessctl
> +    power-profiles-daemon
> +    gammastep
> +    usbguard
> +    upower
> +  ];

Which comment this

` # Check src/utils/dependencies.py`

or should I add this comment

`dbus is called by pydbus. pipewire is unused (it uses pactl, which goes through pulse compatibility layer of pipewire).`
