From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Cups browsed 2.x
Date: Fri, 27 Sep 2024 10:01:41 +0000
Message-ID: <338374.rc1778364253@nixpkgs.nixlore.dev>
In-Reply-To: <338374.patch.00002c5d7393@nixpkgs.nixlore.dev>
References: <338374@nixpkgs.nixlore.dev> <338374.patch.00002c5d7393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338374#discussion_r1778364253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libppd/package.nix b/pkgs/by-name/li/libppd/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    {
> +      description = "Legacy support library for PPD files";
> +      inherit homepage;
> +      changelog = "${homepage}/releases/tag/${version}";
> +      license = licenses.asl20;
> +      maintainers = with maintainers; [ tmarkus ];
> +      platforms = platforms.unix;
> +    };

```suggestion
  meta = {
    description = "Legacy support library for PPD files";
    homepage = "https://github.com/OpenPrinting/libppd";
    changelog = "https://github.com/OpenPrinting/libppd/releases/tag/${version}";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ tmarkus ];
    platforms = lib.platforms.unix;
  };
```
