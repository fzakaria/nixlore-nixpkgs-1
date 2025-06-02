From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/librenms: Add documentation and an option for syslog
Date: Mon, 02 Jun 2025 17:30:25 +0000
Message-ID: <410533.rc2121764511@nixpkgs.nixlore.dev>
In-Reply-To: <410533.rc2121715722@nixpkgs.nixlore.dev>
References: <410533@nixpkgs.nixlore.dev> <410533.rc2121715722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410533#discussion_r2121764511
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
> @@ -354,7 +376,11 @@ in
>        description = ''
>          Attrset of the LibreNMS configuration.
>          See <https://docs.librenms.org/Support/Configuration/> for reference.
> -        All possible options are listed [here](https://github.com/librenms/librenms/blob/master/misc/config_definitions.json).
> +
> +        All possible options and their defaults are listed [here](https://github.com/librenms/librenms/blob/master/misc/config_definitions.json).

I updated the links with a permalink but used the previous version because that is what corresponds to the package currently in NixOS.

All solutions aren't great:
- Use the new link and might show options that don't work with NixOS.
- Use the link to the matching tag which gets outdated when the package gets updated or the tag could get removed.
- Use the permalink which might get outdated when the package gets updated.

Can we use Nix code inside the documentation to get the version from the derivation?
