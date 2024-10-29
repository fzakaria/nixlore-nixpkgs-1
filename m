From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: init at 0.6.2
Date: Tue, 29 Oct 2024 12:46:45 +0000
Message-ID: <345444.rc1820728465@nixpkgs.nixlore.dev>
In-Reply-To: <345444.patch.975f4c45ae5c@nixpkgs.nixlore.dev>
References: <345444@nixpkgs.nixlore.dev> <345444.patch.975f4c45ae5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345444#discussion_r1820728465
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +      src
> +      meta
> +      ;
> +
> +    npmFlags = [ "--legacy-peer-deps" ];
> +
> +    patches = [
> +      ./0001-fix-build.patch

```suggestion
      # add missing @esbuild for multi platform
      # https://github.com/henrygd/beszel/pull/235
      ./0001-fix-build.patch
```
