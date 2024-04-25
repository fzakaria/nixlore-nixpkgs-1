From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc/release-notes: towards uniform style
Date: Thu, 25 Apr 2024 11:55:12 +0000
Message-ID: <306235.rc1579343144@nixpkgs.nixlore.dev>
In-Reply-To: <306235.rc1576448573@nixpkgs.nixlore.dev>
References: <306235@nixpkgs.nixlore.dev> <306235.rc1576448573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306235#discussion_r1579343144
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -450,36 +450,36 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
> [...]
> -- (TODO awaiting feedback on code-casing package names) MATE has been updated to 1.28.
> +- (TODO awaiting feedback on code-casing package names) MATE has been updated to `1.28`.
>    - To properly support panel plugins built with Wayland (in-process) support, we are introducing `services.xserver.desktopManager.mate.extraPanelApplets` option, please use that for installing panel applets.
>    - Similarly, please use `services.xserver.desktopManager.mate.extraCajaExtensions` option for installing Caja extensions.
>    - To use the Wayland session, enable `services.xserver.desktopManager.mate.enableWaylandSession`. This is opt-in for now as it is in early stage and introduces a new set of Wayfire closure. Due to [known issues with LightDM](https://github.com/canonical/lightdm/issues/63), we suggest using SDDM for display manager.
> 
> -- The (TODO awaiting feedback on code-casing package names) Budgie module installs gnome-terminal by default (instead of mate-terminal).
> +- `budgie` module installs `gnome.gnome-terminal` by default (instead of `mate.mate-terminal`).

I like this fully-qualified approach.

I've pushed a commit that implements it.

Waiting for this PR to be merged before submitting the next batch.
