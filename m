From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typeinc: init at 1.0.1
Date: Fri, 27 Jun 2025 15:10:17 +0000
Message-ID: <418369.rc2172255701@nixpkgs.nixlore.dev>
In-Reply-To: <418369.rc2172057503@nixpkgs.nixlore.dev>
References: <418369@nixpkgs.nixlore.dev> <418369.rc2172057503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418369#discussion_r2172255701
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typeinc/package.nix b/pkgs/by-name/ty/typeinc/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  postInstall = ''
> +    installManPage docs/man/typeinc.1
> +  '';
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;

> You can patch it in postPatch

I just downloaded v1.0.2 using `fetchurl`, where the version of pyproject.toml is indeed 1.0.2, Could it be an issue with fetchFormGithub?
But again I ran into the problem that the version of the dependent setuptools was too low :(
