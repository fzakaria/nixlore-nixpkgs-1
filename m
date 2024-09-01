From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] balatro: init at 1.0.1n, lovely-injector: init at 0.6.0
Date: Sun, 01 Sep 2024 02:06:46 +0000
Message-ID: <338610.rc1739952958@nixpkgs.nixlore.dev>
In-Reply-To: <338610.patch.1f9c0c6655af@nixpkgs.nixlore.dev>
References: <338610@nixpkgs.nixlore.dev> <338610.patch.1f9c0c6655af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338610#discussion_r1739952958
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lovely-injector/package.nix b/pkgs/by-name/lo/lovely-injector/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +  # Disable tests, they are broken on my machine
> +  doCheck = false;
> +  # lovely-injector depends on nightly features
> +  RUSTC_BOOTSTRAP = 1;
> +
> +  meta = with pkgs.lib; {
> +    description = "A runtime lua injector for games built with LÖVE";

```suggestion
    description = "Runtime lua injector for games built with LÖVE";
```
