From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] baikal: init at 0.10.1
Date: Wed, 09 Apr 2025 10:17:13 +0000
Message-ID: <370473.rc2035054404@nixpkgs.nixlore.dev>
In-Reply-To: <370473.rc2030913132@nixpkgs.nixlore.dev>
References: <370473@nixpkgs.nixlore.dev> <370473.rc2030913132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370473#discussion_r2035054404
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/baikal.nix b/nixos/modules/services/web-apps/baikal.nix
> @@ -0,0 +1,134 @@
> [...]
> +      description = "baikal service user";
> +      isSystemUser = true;
> +      inherit (cfg) group;
> +    };
> +
> +    users.groups.${cfg.group} = lib.optionalAttrs (cfg.group == common-name) { };
> +
> +    systemd.tmpfiles.rules = [

Done.
