From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/authentik: init module, authentik: 2024.6.4 -> 2024.8.3
Date: Fri, 04 Oct 2024 14:57:38 +0000
Message-ID: <345940.rc1787848641@nixpkgs.nixlore.dev>
In-Reply-To: <345940.rc1785505722@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev> <345940.rc1785505722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940#discussion_r1787848641
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authentik.nix b/nixos/modules/services/security/authentik.nix
> @@ -0,0 +1,207 @@
> [...]
> +    ProtectKernelModules = true;
> +    ProtectControlGroups = true;
> +    SystemCallFilter = "~@cpu-emulation @keyring @module @obsolete @raw-io @reboot @swap @sync";
> +    ConfigurationDirectory = "authentik";
> +  };
> +in
> +{
> +  options.services.authentik = {

Fair enough
