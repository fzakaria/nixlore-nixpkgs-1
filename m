From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hvm3: init at 0.1.0.0-unstable-2025-03-18
Date: Wed, 19 Mar 2025 07:13:14 +0000
Message-ID: <375700.rc2002592636@nixpkgs.nixlore.dev>
In-Reply-To: <375700.patch.28042bba5e30@nixpkgs.nixlore.dev>
References: <375700@nixpkgs.nixlore.dev> <375700.patch.28042bba5e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375700#discussion_r2002592636
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hv/hvm3/package.nix b/pkgs/by-name/hv/hvm3/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +        's/([a-zA-Z0-9_-]+) (\^>=|==)[^,]*,/\1,/g' \
> +        HVM3.cabal
> +    '';
> +
> +    # Test suite does nothing.
> +    doCheck = false;
> +
> +    # maintainers = with lib.maintainers; [ joaomoreira ];

```suggestion
    maintainers = with lib.maintainers; [ joaomoreira ];
```
Now that the other PR is merged
