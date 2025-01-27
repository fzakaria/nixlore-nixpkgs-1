From: "KongrooParadox" <KongrooParadox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprland: 0.46.2 -> 0.47.0
Date: Mon, 27 Jan 2025 22:33:09 +0000
Message-ID: <377413.c2617038082@nixpkgs.nixlore.dev>
In-Reply-To: <377413@nixpkgs.nixlore.dev>
References: <377413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377413#issuecomment-2617038082
X-GitHub-Login: KongrooParadox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM! Great work on your first PR here!
> 
> I'd like `hyprutils` to be ordered as the first commit, as it's the lowest in the hypr stack, but that's just a nit. Shouldn't affect things.

You are correct, I have ordered the commits as requested.

However all hyprlandPlugins are broken (at least on aarch64-linux).
> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 377413`
> ### `aarch64-linux`
> https://github.com/hyprwm/hyprland-plugins/tags
> ❌ 13 packages failed to build:
> 
>     * hyprlandPlugins.borders-plus-plus
> 
>     * hyprlandPlugins.csgo-vulkan-fix
> 
>     * hyprlandPlugins.hy3
> 
>     * hyprlandPlugins.hypr-dynamic-cursors
> 
>     * hyprlandPlugins.hyprbars
> 
>     * hyprlandPlugins.hyprexpo
> 
>     * hyprlandPlugins.hyprfocus
> 
>     * hyprlandPlugins.hyprgrass
> 
>     * hyprlandPlugins.hyprscroller
> 
>     * hyprlandPlugins.hyprspace
> 
>     * hyprlandPlugins.hyprsplit
> 
>     * hyprlandPlugins.hyprtrails
> 
>     * hyprlandPlugins.hyprwinwrap
Should we wait until a new release tag is available for [hyprland-plugins](https://github.com/hyprwm/hyprland-plugins/tags) before merging this ? @fufexan
