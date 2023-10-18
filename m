From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] presenterm: init at 0.2.0
Date: Wed, 18 Oct 2023 20:58:09 +0000
Message-ID: <261909.rc1364527578@nixpkgs.nixlore.dev>
In-Reply-To: <261909.patch.3d06297aca04@nixpkgs.nixlore.dev>
References: <261909@nixpkgs.nixlore.dev> <261909.patch.3d06297aca04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261909#discussion_r1364527578
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/presenterm/package.nix b/pkgs/by-name/pr/presenterm/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = version;
> +    hash = "sha256-mNWnUUezKIffh5gMgMMdvApNZZTxxB8XrL0jFLyBxuk=";
> +  };
> +
> +  cargoHash = "sha256-JLPJLhWN/yXpPIHa+FJ2aQ/GDUFKtZ7t+/8rvR8WNKM=";
> +
> +  meta = with lib; {
> +    description = "A terminal based slideshow tool.";

```suggestion
    description = "A terminal based slideshow tool";
```
