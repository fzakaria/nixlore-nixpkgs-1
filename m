From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/librenms: Add documentation and an option for syslog
Date: Thu, 03 Jul 2025 18:39:13 +0000
Message-ID: <410533.rc2183504181@nixpkgs.nixlore.dev>
In-Reply-To: <410533.rc2182718336@nixpkgs.nixlore.dev>
References: <410533@nixpkgs.nixlore.dev> <410533.rc2182718336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410533#discussion_r2183504181
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
> @@ -354,7 +376,11 @@ in
>        description = ''
>          Attrset of the LibreNMS configuration.
>          See <https://docs.librenms.org/Support/Configuration/> for reference.
> -        All possible options are listed [here](https://github.com/librenms/librenms/blob/master/resources/definitions/config_definitions.json).
> +
> +        All possible options and their defaults are listed [here](https://github.com/librenms/librenms/blob/88fe1a7abdb500d9a2d4c45f9872df54c9ff8062/misc/config_definitions.json).

Yeah I know I discussed this already in this comment here but didn't get a reply to my question: https://github.com/NixOS/nixpkgs/pull/410533#discussion_r2121764511
