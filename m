From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: Switch default implementation to broker
Date: Tue, 02 Apr 2024 00:52:32 +0000
Message-ID: <299812.rc1547014058@nixpkgs.nixlore.dev>
In-Reply-To: <299812.patch.72105a320511@nixpkgs.nixlore.dev>
References: <299812@nixpkgs.nixlore.dev> <299812.patch.72105a320511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299812#discussion_r1547014058
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -65,6 +65,8 @@ Use `services.pipewire.extraConfig` or `services.pipewire.configPackages` for Pi
>  
>  - Plasma 6 is now available and can be installed with `services.xserver.desktopManager.plasma6.enable = true;`. Plasma 5 will likely be deprecated in the next release (24.11). Note that Plasma 6 runs as Wayland by default, and the X11 session needs to be explicitly selected if necessary.
>  
> +- The dbus default implementation is now dbus broker instead of the classic dbus deamon. This should result in better performance and reliability without any incompatibilities.

Not without ANY imcompatibility.

https://github.com/bus1/dbus-broker/wiki/Deviations

(I suggest we attach this link for people to review)
