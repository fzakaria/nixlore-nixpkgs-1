From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opengfw: init at 0.4.0 (+NixOS module)
Date: Wed, 03 Apr 2024 15:09:33 +0000
Message-ID: <290008.rc1549941572@nixpkgs.nixlore.dev>
In-Reply-To: <290008.patch.86ae0fca93f4@nixpkgs.nixlore.dev>
References: <290008@nixpkgs.nixlore.dev> <290008.patch.86ae0fca93f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290008#discussion_r1549941572
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/opengfw.nix b/nixos/modules/services/networking/opengfw.nix
> @@ -0,0 +1,360 @@
> [...]
> +        Working directory of service and home of `opengfw.user`.
> +      '';
> +    };
> +
> +    logFile = mkOption {
> +      default = null;
> +      type = types.nullOr types.singleLineStr;
> +      example = "/home/user/opengfw.log";

I would suggest using a path which makes more sense, like `/var/lib/opengfw/opengfw.log`.
