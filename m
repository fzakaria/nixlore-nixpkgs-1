From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godini: init at 1.0.0, treegen: init at 1.1.0
Date: Sat, 28 Dec 2024 03:07:55 +0000
Message-ID: <368704.rc1898781621@nixpkgs.nixlore.dev>
In-Reply-To: <368704.patch.e2ff22d3d71b@nixpkgs.nixlore.dev>
References: <368704@nixpkgs.nixlore.dev> <368704.patch.e2ff22d3d71b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368704#discussion_r1898781621
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/godini/package.nix b/pkgs/by-name/go/godini/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-hocnLCzWN8srQcO3BMNkd2lt0m54Qe7sqAhUxVZlz1k=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/bilbilak/${pname}/config.Version=${version}"

```suggestion
    "-X github.com/bilbilak/godini/config.Version=${version}"
```
