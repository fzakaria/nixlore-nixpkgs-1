From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] motoc: init at 0.2.0
Date: Sat, 07 Sep 2024 08:02:17 +0000
Message-ID: <340172.rc1747999475@nixpkgs.nixlore.dev>
In-Reply-To: <340172.patch.e765a3f46694@nixpkgs.nixlore.dev>
References: <340172@nixpkgs.nixlore.dev> <340172.patch.e765a3f46694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340172#discussion_r1747999475
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/motoc/package.nix b/pkgs/by-name/mo/motoc/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  meta = {
> +    description = "MOnado Tracking Origin Calibration program";
> +    homepage = "https://github.com/galister/motoc";
> +    changelog = "https://github.com/galister/motoc/releases";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ pandapip1 ];
> +    mainProgram = "motoc";
> +    platforms = lib.platforms.all;

```suggestion
```

Rust has its available platforms in buildRustPackage by default
