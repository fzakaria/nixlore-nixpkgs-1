From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hpp-fcl -> coal: 2.4.5 -> 3.0.0
Date: Fri, 13 Dec 2024 15:38:50 +0000
Message-ID: <357705.rc1884118750@nixpkgs.nixlore.dev>
In-Reply-To: <357705.patch.eb1b38d147a5@nixpkgs.nixlore.dev>
References: <357705@nixpkgs.nixlore.dev> <357705.patch.eb1b38d147a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357705#discussion_r1884118750
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coal/package.nix b/pkgs/by-name/co/coal/package.nix
> @@ -74,8 +79,8 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    meta = {
> -    description = "Extension of the Flexible Collision Library";
> -    homepage = "https://github.com/humanoid-path-planner/hpp-fcl";
> +    description = "Collision Detection Library, previously hpp-fcl";
> +    homepage = "https://github.com/coal-library/coal";
>      license = lib.licenses.bsd3;

```suggestion
    homepage = "https://github.com/coal-library/coal";
    changelog = "https://github.com/coal-library/coal/releases/tag/${src.tag}";
    license = lib.licenses.bsd3;
```
