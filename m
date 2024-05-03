From: "Sleepful" <Sleepful@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kimai: init at 2.10.0
Date: Fri, 03 May 2024 16:30:45 +0000
Message-ID: <296049.rc1589428312@nixpkgs.nixlore.dev>
In-Reply-To: <296049.rc1527631702@nixpkgs.nixlore.dev>
References: <296049@nixpkgs.nixlore.dev> <296049.rc1527631702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296049#discussion_r1589428312
X-GitHub-Login: Sleepful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kimai.nix b/nixos/modules/services/web-apps/kimai.nix
> @@ -0,0 +1,218 @@
> [...]
> +      description = lib.mdDoc ''
> +        The MAILER_URL env var from KIMAI:
> +        https://github.com/kimai/kimai/blob/main/.env.dist#L30
> +      '';
> +    };
> +    appSecret = mkOption {
> +      type = types.str;
> +      default = "change_this_to_something_unique";

@SuperSandro2000 
Is it considered safer to ask for a file path instead of a string? Because I have not seen that in a lot of other packages.
