From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprlandPlugins.hyprgrass: init at 0.7.0, wf-touch: init at 0-unstable-2021-03-19
Date: Wed, 10 Jul 2024 18:27:40 +0000
Message-ID: <325572.rc1672766044@nixpkgs.nixlore.dev>
In-Reply-To: <325572.rc1671573225@nixpkgs.nixlore.dev>
References: <325572@nixpkgs.nixlore.dev> <325572.rc1671573225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325572#discussion_r1672766044
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wf/wf-touch/package.nix b/pkgs/by-name/wf/wf-touch/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Touchscreen gesture library";
> +    homepage = "https://github.com/WayfireWM/wf-touch";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ donovanglover ];
> +    platforms = lib.platforms.all;

Mainly did `unix` for `wf-touch` since the other Wayfire stuff in nixpkgs had `unix`. `hyprgrass` is still `linux`
