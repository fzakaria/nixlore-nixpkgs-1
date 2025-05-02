From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Fri, 02 May 2025 03:20:10 +0000
Message-ID: <329496.rc2071045629@nixpkgs.nixlore.dev>
In-Reply-To: <329496.patch.4779750bba10@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev> <329496.patch.4779750bba10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#discussion_r2071045629
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/lemurs.nix b/nixos/modules/services/display-managers/lemurs.nix
> @@ -0,0 +1,108 @@
> [...]
> +        TTYVHangup = "yes";
> +      };
> +      # Don't kill a user session when using nixos-rebuild
> +      restartIfChanged = false;
> +    };
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [ stunkymonkey ];

```suggestion
  meta.maintainers = with lib.maintainers; [
    stunkymonkey
    nullcube
  ];
```
