From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-distributed-owners: init at 0.1.11
Date: Mon, 23 Jun 2025 09:08:38 +0000
Message-ID: <418605.rc2161106116@nixpkgs.nixlore.dev>
In-Reply-To: <418605.patch.fe178c802f63@nixpkgs.nixlore.dev>
References: <418605@nixpkgs.nixlore.dev> <418605.patch.fe178c802f63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418605#discussion_r2161106116
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-distributed-owners/package.nix b/pkgs/by-name/gi/github-distributed-owners/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "andrewring";
> +    repo = "github-distributed-owners";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-oLRcH1lgRxlYIlyk3bPWO5YmCIq462YUjBjMSPOF7Ic=";
> +  };
> +
> +  cargoHash = "sha256-pt/GoXF/uSU78pZqG8PgFe+tlbwZH2qpGQD7jgC52NM=";
> +

```suggestion

  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "--version";
  doInstallCheck = true;

```
