From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readexpro: init at 1.2
Date: Sat, 17 May 2025 21:03:14 +0000
Message-ID: <407653.rc2094209269@nixpkgs.nixlore.dev>
In-Reply-To: <407653.patch.74b21252eeb2@nixpkgs.nixlore.dev>
References: <407653@nixpkgs.nixlore.dev> <407653.patch.74b21252eeb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407653#discussion_r2094209269
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readexpro/package.nix b/pkgs/by-name/re/readexpro/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ThomasJockin";
> +    repo = "readexpro";
> +    #url = "https://github.com/ThomasJockin/readexpro.git";
> +    rev = "563dfbb36ae45e52ec50829b016ce724ac2fca70";
> +    #sparseCheckout = [
> +    #  "/fonts"
> +    #];

Delete the commented out lines and maybe add an explanation to why we're not using a tagged release (in this case it's because there isn't one), for people who might look at this in the future 
```suggestion
	# Upstream repository does not have any tagged releases
    rev = "563dfbb36ae45e52ec50829b016ce724ac2fca70";
```
