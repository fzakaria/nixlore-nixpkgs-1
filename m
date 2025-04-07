From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stown: add nix-update-script
Date: Mon, 07 Apr 2025 17:54:23 +0000
Message-ID: <396866.rc2031727976@nixpkgs.nixlore.dev>
In-Reply-To: <396866.rc2031720883@nixpkgs.nixlore.dev>
References: <396866@nixpkgs.nixlore.dev> <396866.rc2031720883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396866#discussion_r2031727976
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stown/package.nix b/pkgs/by-name/st/stown/package.nix
> @@ -30,8 +31,10 @@ python3Packages.buildPythonApplication {
>      versionCheckHook
>    ];
>  
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = {
> -    description = "Manage file system object mapping via symlinks. Lightweight alternative to GNU Stow";
> +    description = "Manage file system object mapping via symlinks. Lightweight alternative to GNU Stow.";

Reverted to previous text.
