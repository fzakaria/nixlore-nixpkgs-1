From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lz4json: init at 2-unstable-2019-12-29
Date: Tue, 16 Jul 2024 03:56:39 +0000
Message-ID: <327009.rc1678721320@nixpkgs.nixlore.dev>
In-Reply-To: <327009.patch.126435079083@nixpkgs.nixlore.dev>
References: <327009@nixpkgs.nixlore.dev> <327009.patch.126435079083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327009#discussion_r1678721320
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lz/lz4json/package.nix b/pkgs/by-name/lz/lz4json/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +      install -D lz4jsoncat $out/bin/lz4jsoncat
> +  '';
> +
> +  meta = with lib; {
> +    description = "LZ4 JSON compressor for Mozilla proprietary format";
> +    homepage = https://github.com/andikleen/lz4json;
> +    license = licenses.unfree;
> +    maintainers = [ "afermg" ];

You should have to add yourself to maintainers list to nixpkgs repo like https://github.com/NixOS/nixpkgs/commit/9fdd1c1e586c337abdf881f51b0088f234a55b34

and 
```suggestion
    maintainers = with maintainers; [ afermg ];
```
