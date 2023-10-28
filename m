From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rebuildable system & appliance
Date: Sat, 28 Oct 2023 11:28:28 +0000
Message-ID: <263462.rc1375237951@nixpkgs.nixlore.dev>
In-Reply-To: <263462.rc1375211569@nixpkgs.nixlore.dev>
References: <263462@nixpkgs.nixlore.dev> <263462.rc1375211569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263462#discussion_r1375237951
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/non-switchable-systems.section.md b/nixos/doc/manual/development/non-switchable-systems.section.md
> @@ -0,0 +1,21 @@
> [...]
> +```
> +
> +The most notable deviation of this profile from a standard NixOS system is that
> +it disables your system from re-building itself. It sets
> +`config.system.switch.enable = false;`, which excludes
> +`switch-to-configuration`, the central script called by `nixos-rebuild`, from
> +your system. Removing this script makes the image lighter and slightly more
> +secure.

You're right of course. Changed the wording slightly. Should be more accurate now.
