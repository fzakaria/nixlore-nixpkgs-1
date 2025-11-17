From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/librenms: Add documentation and an option for syslog
Date: Mon, 17 Nov 2025 14:42:00 +0000
Message-ID: <410533.rc2534352987@nixpkgs.nixlore.dev>
In-Reply-To: <410533.patch.8a2252d91197@nixpkgs.nixlore.dev>
References: <410533@nixpkgs.nixlore.dev> <410533.patch.8a2252d91197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410533#discussion_r2534352987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms.md b/nixos/modules/services/monitoring/librenms.md
> @@ -0,0 +1,94 @@
> [...]
> +```
> +
> +## Configuring LibreNMS
> +
> +If you want to configure LibreNMS you can use the [services.librenms.settings](#opt-services.librenms.settings) option.
> +See https://docs.librenms.org/Support/Configuration/ for reference, all possible options are listed there.
> +Be aware, that in case you want to extend a setting that is of type list, you will overwrite the defaults and not extend them.
> +Therefore you have to include the defaults as well, if you want to use them.

Same as below
