From: "Freax13" <Freax13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snpguest: init at 0.6.0
Date: Thu, 15 Aug 2024 08:24:39 +0000
Message-ID: <334594.rc1718114668@nixpkgs.nixlore.dev>
In-Reply-To: <334594.patch.c586f01e11b5@nixpkgs.nixlore.dev>
References: <334594@nixpkgs.nixlore.dev> <334594.patch.c586f01e11b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334594#discussion_r1718114668
X-GitHub-Login: Freax13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snpguest/package.nix b/pkgs/by-name/sn/snpguest/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  meta = {
> +    description = "CLI tool for interacting with SEV-SNP guest environment";
> +    homepage = "https://github.com/virtee/snpguest";
> +    changelog = "https://github.com/virtee/snpguest/releases/tag/v${version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ katexochen ];
> +    mainProgram = "snpguest";
> +    platform = "x86_64-linux";

```suggestion
    platforms = [ "x86_64-linux" ];
```

platform [isn't](https://gist.github.com/GrahamcOfBorg/fda86ff4f3398d2e8d437755ae2fcdc8) a thing.
