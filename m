From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frequest: init at 1.2a
Date: Sun, 31 Dec 2023 01:25:18 +0000
Message-ID: <277814.rc1438769672@nixpkgs.nixlore.dev>
In-Reply-To: <277814.patch.d5294127e999@nixpkgs.nixlore.dev>
References: <277814@nixpkgs.nixlore.dev> <277814.patch.d5294127e999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277814#discussion_r1438769672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frequest/package.nix b/pkgs/by-name/fr/frequest/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    description = "A fast, lightweight and opensource desktop application to make HTTP(s) requests";
> +    homepage = "https://fabiobento512.github.io/FRequest";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ eliandoran ];
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "frequest";
> +  };
> +

```suggestion
```
