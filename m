From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nixos/,}cockpit: add branding + small fixes
Date: Fri, 05 Sep 2025 15:09:39 +0000
Message-ID: <413033.rc2325361232@nixpkgs.nixlore.dev>
In-Reply-To: <413033.patch.1caba3e5d9bd@nixpkgs.nixlore.dev>
References: <413033@nixpkgs.nixlore.dev> <413033.patch.1caba3e5d9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413033#discussion_r2325361232
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cockpit/package.nix b/pkgs/by-name/co/cockpit/package.nix
> @@ -37,6 +37,9 @@
>    systemd,
>    udev,
>    xmlto,
> +
> +  withBranding ? true,
> +  nixos-icons ? null,

I think this param (nixos-icons) would benefit from a small comment to explain what is expected in it (an example would be good).
And is it not possible to enable it by default with a value for the NixOS icon?
