From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitsnpicas: init at 2.1
Date: Wed, 11 Jun 2025 02:51:27 +0000
Message-ID: <409810.rc2139094736@nixpkgs.nixlore.dev>
In-Reply-To: <409810.patch.29ed443f2cf1@nixpkgs.nixlore.dev>
References: <409810@nixpkgs.nixlore.dev> <409810.patch.29ed443f2cf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409810#discussion_r2139094736
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitsnpicas/package.nix b/pkgs/by-name/bi/bitsnpicas/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +    homepage = "https://github.com/kreativekorp/bitsnpicas";
> +    # Written in https://github.com/kreativekorp/bitsnpicas/blob/v2.1/main/java/BitsNPicas/LICENSE
> +    license = lib.licenses.mpl11;
> +    mainProgram = "bitsnpicas";
> +    maintainers = with lib.maintainers; [
> +      kachick
> +    ];
> +    platforms = lib.platforms.all;

```suggestion
    inherit (jdk.meta) platforms;
```
