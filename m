From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usque: init at 1.4.1
Date: Thu, 17 Apr 2025 05:16:24 +0000
Message-ID: <399064.rc2048246629@nixpkgs.nixlore.dev>
In-Reply-To: <399064.rc2048017626@nixpkgs.nixlore.dev>
References: <399064@nixpkgs.nixlore.dev> <399064.rc2048017626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399064#discussion_r2048246629
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usque/package.nix b/pkgs/by-name/us/usque/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +      --zsh <($out/bin/usque completion zsh)
> +  '';
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";

Please see https://github.com/NixOS/nixpkgs/pull/312965#discussion_r1826519700 for discussion on this when packaging another package earlier.
