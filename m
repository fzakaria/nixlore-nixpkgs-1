From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 07:38:54 +0000
Message-ID: <368404.rc1898330446@nixpkgs.nixlore.dev>
In-Reply-To: <368404.rc1898326687@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.rc1898326687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898330446
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +
> +  NIX_LDFLAGS = [ "-lX11" ];
> +
> +  nativeInstallCheckInputs = [
> +      versionCheckHook
> +  ];
> +
> +  versionCheckProgramArg = [ "--version" ];

Line 84 of this file enables it.
