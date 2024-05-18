From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smtp4dev: init at 3.3.4
Date: Sat, 18 May 2024 21:56:15 +0000
Message-ID: <301010.rc1605902295@nixpkgs.nixlore.dev>
In-Reply-To: <301010.rc1605391165@nixpkgs.nixlore.dev>
References: <301010@nixpkgs.nixlore.dev> <301010.rc1605391165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301010#discussion_r1605902295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  inherit version src npmRoot;
> +  pname = "smtp4dev";
> +
> +  nativeBuildInputs = [
> +    nodejs
> +    nodejs.python
> +    npmHooks.npmConfigHook
> +    gcc

Yeah, probably unless the software really wants gcc
