From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rauthy: init
Date: Mon, 10 Mar 2025 19:36:19 +0000
Message-ID: <371091.rc1987907341@nixpkgs.nixlore.dev>
In-Reply-To: <371091.rc1986352759@nixpkgs.nixlore.dev>
References: <371091@nixpkgs.nixlore.dev> <371091.rc1986352759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371091#discussion_r1987907341
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/rauthy.nix b/nixos/modules/services/security/rauthy.nix
> @@ -0,0 +1,103 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.rauthy = {
> +      description = "rauthy";
> +      after = [
> +        "postgresql.service"
> +      ];

Definitely, thanks for the reminder
