From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfirePlugins.windecor: init at 0.8.0
Date: Sun, 24 Dec 2023 12:12:43 +0000
Message-ID: <276334.rc1435814992@nixpkgs.nixlore.dev>
In-Reply-To: <276334.patch.53d428795261@nixpkgs.nixlore.dev>
References: <276334@nixpkgs.nixlore.dev> <276334.patch.53d428795261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276334#discussion_r1435814992
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/windecor.nix b/pkgs/applications/window-managers/wayfire/windecor.nix
> @@ -0,0 +1,63 @@
> [...]
> +    libinput
> +    libxkbcommon
> +    librsvg
> +    libGL
> +    xcbutilwm
> +  ];
> +
> +  mesonFlags = [ "--sysconfdir /etc" ];

can it be written as 

```suggestion
  mesonFlags = [ "--sysconfdir=/etc" ];
```

?
