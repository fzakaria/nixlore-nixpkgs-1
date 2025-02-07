From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tooling-language-server: init at 0.4.2
Date: Fri, 07 Feb 2025 08:31:52 +0000
Message-ID: <374787.rc1946147582@nixpkgs.nixlore.dev>
In-Reply-To: <374787.rc1945597049@nixpkgs.nixlore.dev>
References: <374787@nixpkgs.nixlore.dev> <374787.rc1945597049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374787#discussion_r1946147582
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tooling-language-server/package.nix b/pkgs/by-name/to/tooling-language-server/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = [ "--version" ];
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A language server for tools & package managers";

Good catch, thx 😄
