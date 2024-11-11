From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brother-dcpl2550dw: init at 4.0.0-1
Date: Mon, 11 Nov 2024 13:05:05 +0000
Message-ID: <321125.rc1836642731@nixpkgs.nixlore.dev>
In-Reply-To: <321125.patch.0d09968cd69f@nixpkgs.nixlore.dev>
References: <321125@nixpkgs.nixlore.dev> <321125.patch.0d09968cd69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321125#discussion_r1836642731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brother-dcpl2550dw/package.nix b/pkgs/by-name/br/brother-dcpl2550dw/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +        services.printing.drivers = [
> +          pkgs.brother-dcpl2550dw
> +        ];
> +      ...
> +      ```
> +    '';
> +    license = licenses.unfree;
> +    platforms = builtins.map (arch: "${arch}-linux") arches;

```suggestion
    platforms = map (arch: "${arch}-linux") arches;
```
