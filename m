From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guymager: init at 0.8.13
Date: Fri, 12 Jul 2024 02:49:32 +0000
Message-ID: <278529.rc1675040555@nixpkgs.nixlore.dev>
In-Reply-To: <278529.patch.168d5617a278@nixpkgs.nixlore.dev>
References: <278529@nixpkgs.nixlore.dev> <278529.patch.168d5617a278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278529#discussion_r1675040555
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguytools/package.nix b/pkgs/by-name/li/libguytools/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    mkdir -p $out
> +    cp -r lib $out/
> +    cp -r include $out/
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A small programming toolbox";

```suggestion
    description = "Small programming toolbox";
```
