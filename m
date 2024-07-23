From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/goatcounter: init
Date: Tue, 23 Jul 2024 18:22:20 +0000
Message-ID: <327184.rc1688511429@nixpkgs.nixlore.dev>
In-Reply-To: <327184.rc1688464812@nixpkgs.nixlore.dev>
References: <327184@nixpkgs.nixlore.dev> <327184.rc1688464812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327184#discussion_r1688511429
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/goatcounter.nix b/nixos/modules/services/web-apps/goatcounter.nix
> @@ -0,0 +1,78 @@
> [...]
> +        ExecStart = lib.escapeShellArgs (
> +          [
> +            (lib.getExe cfg.package)
> +            "serve"
> +            "-listen"
> +            "${cfg.address}:${toString cfg.port}"
> +          ]
> +          ++ lib.strings.optionalString cfg.proxy [

done
