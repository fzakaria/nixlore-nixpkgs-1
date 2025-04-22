From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python313Packages.]scspell: init at 2.3
Date: Tue, 22 Apr 2025 17:18:17 +0000
Message-ID: <400760.rc2054531673@nixpkgs.nixlore.dev>
In-Reply-To: <400760.rc2054434393@nixpkgs.nixlore.dev>
References: <400760@nixpkgs.nixlore.dev> <400760.rc2054434393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400760#discussion_r2054531673
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scspell/default.nix b/pkgs/development/python-modules/scspell/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    pyxdg
> +  ];
> +
> +  nativeCheckInputs = [
> +    versionCheckHook

I've added `versionCheckProgramArg = "--version";`
