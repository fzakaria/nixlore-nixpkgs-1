From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.wandb: 0.16.0 -> 0.18.5
Date: Tue, 22 Oct 2024 15:52:23 +0000
Message-ID: <350098.rc1810992527@nixpkgs.nixlore.dev>
In-Reply-To: <350098.patch.d92fb02eb726@nixpkgs.nixlore.dev>
References: <350098@nixpkgs.nixlore.dev> <350098.patch.d92fb02eb726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350098#discussion_r1810992527
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -1,322 +1,324 @@
> [...]
> +
> +    nativeInstallCheckInputs = [
> +      versionCheckHook
> +    ];
> +    versionCheckProgramArg = [ "--version" ];
> +    doInstallCheck = true;
> +
> +    __darwinAllowLocalNetworking = true;

same note here re this flag being deprecated/removed
