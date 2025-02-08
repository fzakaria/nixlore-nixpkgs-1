From: "qxrein" <qxrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pimsync: 0.1.0 -> 0.2.0
Date: Sat, 08 Feb 2025 16:02:26 +0000
Message-ID: <380387.rc1947857864@nixpkgs.nixlore.dev>
In-Reply-To: <380387.rc1947854855@nixpkgs.nixlore.dev>
References: <380387@nixpkgs.nixlore.dev> <380387.rc1947854855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380387#discussion_r1947857864
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pimsync/package.nix b/pkgs/by-name/pi/pimsync/package.nix
> @@ -5,37 +5,47 @@
> [...]
> +    hash = "sha256-mNOKAnBpCo4LFn7l16UG7V3cCJkUhRxhB/0jwoPLttM=";
>    };
>  
>    useFetchCargoVendor = true;
> -  cargoHash = "sha256-i9t/6z1UJFppv3y7anB+df+UldGP2TynYKKIUAZff5Y=";
> +  cargoHash = "sha256-2Uj+dDtuykQx1tBSGN3AE3Bz904bHfkbhKN3VIeG40M=";
> +
> +  PIMSYNC_VERSION = version;

>[!warning]
>`PIMSYNC_VERSION` is not being used after declaration
