From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usque: init at 1.4.1
Date: Sun, 06 Jul 2025 02:43:14 +0000
Message-ID: <399064.rc2187902158@nixpkgs.nixlore.dev>
In-Reply-To: <399064.patch.80b321b88f9a@nixpkgs.nixlore.dev>
References: <399064@nixpkgs.nixlore.dev> <399064.patch.80b321b88f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399064#discussion_r2187902158
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usque/package.nix b/pkgs/by-name/us/usque/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +        --zsh <(${emulator} $out/bin/usque completion zsh)
> +    ''
> +  );
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";

doesn't seem necessary here, but your free to keep it if you prefer
```suggestion
```
