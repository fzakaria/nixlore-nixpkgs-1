From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpp: init at 10.0.29
Date: Wed, 17 Jan 2024 21:49:17 +0000
Message-ID: <281320.rc1456524313@nixpkgs.nixlore.dev>
In-Reply-To: <281320.patch.57db427b6d89@nixpkgs.nixlore.dev>
References: <281320@nixpkgs.nixlore.dev> <281320.patch.57db427b6d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281320#discussion_r1456524313
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dpp/package.nix b/pkgs/by-name/dp/dpp/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +      an incredibly small memory footprint, even when caching large amounts of data.
> +      This package contains version ${finalAttrs.version} of the DPP library.
> +    '';
> +    homepage = "https://github.com/brainboxdotcc/DPP";
> +    changelog = "https://github.com/brainboxdotcc/DPP/releases/tag/${finalAttrs.src.rev}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ xbz ];
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = lib.platforms.linux;
```
should be fine
