From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunacy: init at 9.4.2.5022
Date: Mon, 01 Jan 2024 18:12:21 +0000
Message-ID: <278108.rc1439067292@nixpkgs.nixlore.dev>
In-Reply-To: <278108.patch.e63e189658a3@nixpkgs.nixlore.dev>
References: <278108@nixpkgs.nixlore.dev> <278108.patch.e63e189658a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278108#discussion_r1439067292
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunacy/package.nix b/pkgs/by-name/lu/lunacy/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  meta = {
> +    description = "Free design software that keeps your flow with AI tools and built-in graphics";
> +    homepage = "https://icons8.com/lunacy";
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ eliandoran ];
> +    platforms = lib.platforms.linux;
> +    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
> +    mainProgram = "lunacy";

```suggestion
    mainProgram = finalAttrs.pname;
```
