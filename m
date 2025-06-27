From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typeinc: init at 1.0.1
Date: Fri, 27 Jun 2025 14:24:09 +0000
Message-ID: <418369.rc2172162039@nixpkgs.nixlore.dev>
In-Reply-To: <418369.rc2172057503@nixpkgs.nixlore.dev>
References: <418369@nixpkgs.nixlore.dev> <418369.rc2172057503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418369#discussion_r2172162039
X-GitHub-Login: Aleksanaa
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

Did you see `Typeinc - version 1.0.1`? It comes from https://github.com/AnirudhG07/Typeinc/blob/main/pyproject.toml#L3. You can patch it in `postPatch`
