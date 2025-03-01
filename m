From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgscv: init package + module
Date: Sat, 01 Mar 2025 20:23:48 +0000
Message-ID: <386064.rc1976485926@nixpkgs.nixlore.dev>
In-Reply-To: <386064.rc1976464944@nixpkgs.nixlore.dev>
References: <386064@nixpkgs.nixlore.dev> <386064.rc1976464944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386064#discussion_r1976485926
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pgscv/package.nix b/pkgs/by-name/pg/pgscv/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ldflags = [
> +    "-a"
> +    "-installsuffix"
> +    "cgo"
> +    "-X=main.appName=pgscv"
> +    "-X=main.gitTag=${src.rev}"
> +    "-X=main.gitCommit=${src.rev}"
> +    "-X=main.gitBranch=${src.rev}"

Done
