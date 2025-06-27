From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typeinc: init at 1.0.1
Date: Fri, 27 Jun 2025 13:31:46 +0000
Message-ID: <418369.rc2172057503@nixpkgs.nixlore.dev>
In-Reply-To: <418369.patch.1e52bfac959e@nixpkgs.nixlore.dev>
References: <418369@nixpkgs.nixlore.dev> <418369.patch.1e52bfac959e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418369#discussion_r2172057503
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

```suggestion
  checkInputs = [ versionCheckHook ];
```

Sorry. https://github.com/NixOS/nixpkgs/issues/420531
