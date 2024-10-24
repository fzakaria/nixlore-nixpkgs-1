From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fruit: init at 3.7.1
Date: Thu, 24 Oct 2024 07:34:41 +0000
Message-ID: <264642.rc1814429080@nixpkgs.nixlore.dev>
In-Reply-To: <264642.patch.fe0686de1b4b@nixpkgs.nixlore.dev>
References: <264642@nixpkgs.nixlore.dev> <264642.patch.fe0686de1b4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264642#discussion_r1814429080
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fruit/package.nix b/pkgs/by-name/fr/fruit/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  cmakeFlags = [ (lib.cmakeBool "FRUIT_USES_BOOST" withBoost) ];
> +  enableParallelBuilding = true;
> +  enableParallelInstalling = true;
> +
> +  meta = {
> +    homepage = "https://github.com/google/fruit";
> +    description = "Fruit, a dependency injection framework for C++";

```suggestion
    description = "Dependency injection framework for C++";
```
