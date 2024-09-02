From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgpkg: init at 0.43.1
Date: Mon, 02 Sep 2024 09:32:52 +0000
Message-ID: <336558.rc1740612466@nixpkgs.nixlore.dev>
In-Reply-To: <336558.patch.1ab344b7e55a@nixpkgs.nixlore.dev>
References: <336558@nixpkgs.nixlore.dev> <336558.patch.1ab344b7e55a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336558#discussion_r1740612466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imgpkg/package.nix b/pkgs/by-name/im/imgpkg/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = {
> +    description = "Store application configuration files in Docker/OCI registries";
> +    homepage = "https://carvel.dev/imgpkg";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ benchand ];
> +    mainProgram = "imgpkg";
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

```suggestion
```
buildGoModule already defaults to this
