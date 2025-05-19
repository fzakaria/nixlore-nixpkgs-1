From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schemat: init at 0.4.0
Date: Mon, 19 May 2025 21:20:47 +0000
Message-ID: <401101.rc2096503994@nixpkgs.nixlore.dev>
In-Reply-To: <401101.patch.e673213ed298@nixpkgs.nixlore.dev>
References: <401101@nixpkgs.nixlore.dev> <401101.patch.e673213ed298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401101#discussion_r2096503994
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/schemat/package.nix b/pkgs/by-name/sc/schemat/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-LFUXohgQQObuyXv0dVzaok922x0G6zd2vqxDvJU506U=";
> +  };
> +
> +  cargoHash = "sha256-YdeeFYETvgWQFkjERRaP3NsqBNLdtWqo67spxrhuYDk=";
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```
