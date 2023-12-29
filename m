From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wg-access-server: init at 0.12.1
Date: Fri, 29 Dec 2023 04:35:54 +0000
Message-ID: <272895.rc1437980076@nixpkgs.nixlore.dev>
In-Reply-To: <272895.patch.369cfec06d76@nixpkgs.nixlore.dev>
References: <272895@nixpkgs.nixlore.dev> <272895.patch.369cfec06d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272895#discussion_r1437980076
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wg-access-server/package.nix b/pkgs/by-name/wg/wg-access-server/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    inherit version src;
> +    pname = "wg-access-server-ui";
> +
> +    npmDepsHash = "sha256-NDjADRnJHOA2gbj7Ah5BQkFZPbqx2vZjarQeO4LBITI=";
> +
> +    prePatch = ''
> +      cd website/
> +    '';

nit:
```suggestion
    sourceRoot = "${src.name}/website"
```
