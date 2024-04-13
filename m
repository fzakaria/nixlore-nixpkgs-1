From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Sat, 13 Apr 2024 12:34:50 +0000
Message-ID: <302136.rc1563996948@nixpkgs.nixlore.dev>
In-Reply-To: <302136.rc1557912178@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.rc1557912178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1563996948
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
> @@ -0,0 +1,356 @@
> [...]
> +      default = defaultGroup;
> +      description = mdDoc ''
> +        Group under which firefly-iii runs. It is best to set this to the group
> +        of whatever webserver is being used as the frontend.
> +      '';
> +    };
> +
> +    package = mkOption {

This doesn't use `mkPackageOption`. I'll change it to use `mkOption` as per your example.
