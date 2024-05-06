From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiance: init at 5.4
Date: Mon, 06 May 2024 09:57:17 +0000
Message-ID: <307683.rc1590788353@nixpkgs.nixlore.dev>
In-Reply-To: <307683.patch.be8664b55598@nixpkgs.nixlore.dev>
References: <307683@nixpkgs.nixlore.dev> <307683.patch.be8664b55598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307683#discussion_r1590788353
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    tk # for wish
> +  ];
> +
> +  meta = with lib; {
> +    description = "A Validated Lighting Simulation Tool";
> +    homepage = "https://github.com/LBNL-ETA/Radiance";
> +    license = licenses.radiance;
> +    maintainers = with maintainers; [ robwalt ];

```suggestion
    license = lib.licenses.radiance;
    maintainers = with lib.maintainers; [ robwalt ];
```
