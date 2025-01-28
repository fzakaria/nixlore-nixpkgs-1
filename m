From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] play: init at 0.3.5
Date: Tue, 28 Jan 2025 08:33:20 +0000
Message-ID: <377500.rc1931729859@nixpkgs.nixlore.dev>
In-Reply-To: <377500.rc1931705147@nixpkgs.nixlore.dev>
References: <377500@nixpkgs.nixlore.dev> <377500.rc1931705147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377500#discussion_r1931729859
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/play/package.nix b/pkgs/by-name/pl/play/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  vendorHash = "sha256-9eP0rhsgpTttYrBG/BNk/ICtaM+zKNBz2H2cHuTSt30=";
> +
> +  modRoot = ".";
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = [ "version" ];

What kind of issue? I just tested the build locally with `doInstallCheck = true;` and it worked fine. Without it the `versionCheckHook` would not get executed and would thus be useless here
