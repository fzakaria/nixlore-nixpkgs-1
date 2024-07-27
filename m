From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isisdl: init at 1.3.20
Date: Sat, 27 Jul 2024 12:00:53 +0000
Message-ID: <312629.rc1693947163@nixpkgs.nixlore.dev>
In-Reply-To: <312629.patch.62ec584ddfc7@nixpkgs.nixlore.dev>
References: <312629@nixpkgs.nixlore.dev> <312629.patch.62ec584ddfc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312629#discussion_r1693947163
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isisdl/package.nix b/pkgs/by-name/is/isisdl/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ];
> +
> +  # disable tests since they require valid login credentials
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = "https://github.com/Emily3403/isisdl";
> +    description = "A downloader for ISIS of TU-Berlin";

```suggestion
    description = "Downloader for ISIS of TU-Berlin";
```
