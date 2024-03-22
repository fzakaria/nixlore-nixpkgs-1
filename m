From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {wayfire, wayfire-plugins-extra}: 0.8.0 -> 0.8.1; wayfirePlugins.{focus-request,wayfire-shadows,wwp-switcher}: init
Date: Fri, 22 Mar 2024 14:37:17 +0000
Message-ID: <296824.rc1535694844@nixpkgs.nixlore.dev>
In-Reply-To: <296824.patch.efae95be3da6@nixpkgs.nixlore.dev>
References: <296824@nixpkgs.nixlore.dev> <296824.patch.efae95be3da6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296824#discussion_r1535694844
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
> @@ -8,6 +8,7 @@
>  , wf-config
>  , cairo
>  , doctest
> +, doxygen

Hmmm, how is this used? I got lost exploring the many subprojects, so far I only see this [in wf-utils as an optional dep](https://github.com/WayfireWM/wf-utils/blob/15f8e16721585ae3eaf278ba71d7064237eb23f5/meson.build#L107) and it is used in a [`run_target`](https://mesonbuild.com/Reference-manual_functions.html#run_target), which we don't run right now
