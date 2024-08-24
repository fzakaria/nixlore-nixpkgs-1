From: "BenChand" <BenChand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgpkg: init at 0.43.1
Date: Sat, 24 Aug 2024 12:05:25 +0000
Message-ID: <336558.rc1729949187@nixpkgs.nixlore.dev>
In-Reply-To: <336558.rc1728854332@nixpkgs.nixlore.dev>
References: <336558@nixpkgs.nixlore.dev> <336558.rc1728854332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336558#discussion_r1729949187
X-GitHub-Login: BenChand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imgpkg/package.nix b/pkgs/by-name/im/imgpkg/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ldflags = [ "-X=carvel.dev/imgpkg/pkg/imgpkg/cmd.Version=${version}" ];
> +
> +  meta = {
> +    description = "Store application configuration files in Docker/OCI registries";
> +    homepage = "https://carvel.dev/imgpkg";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ benchand ];
> +    mainProgram = "imgpkg";

Added platforms for linux and darwin
