From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dness: init at 0.5.7
Date: Fri, 08 Aug 2025 06:02:21 +0000
Message-ID: <411007.rc2262011891@nixpkgs.nixlore.dev>
In-Reply-To: <411007.patch.9fb57fd28795@nixpkgs.nixlore.dev>
References: <411007@nixpkgs.nixlore.dev> <411007.patch.9fb57fd28795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411007#discussion_r2262011891
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dness/package.nix b/pkgs/by-name/dn/dness/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    ];
> +    meta = {
> +      description = "A dynamic DNS updating tool supporting a variety of providers.";
> +      homepage = "https://github.com/nickbabcock/dness";
> +      maintainers = with maintainers; [ logan-barnett ];
> +      platforms = platforms.unix;
> +      license = licenses.mit;
> +    };

```suggestion

  meta = {
    description = "Dynamic DNS updating tool supporting a variety of providers";
    homepage = "https://github.com/nickbabcock/dness";
    maintainers = with lib.maintainers; [ logan-barnett ];
    license = lib.licenses.mit;
  };
```
