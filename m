From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dumphfdl: init at 1.6.1
Date: Tue, 29 Apr 2025 23:37:40 +0000
Message-ID: <402475.rc2067587050@nixpkgs.nixlore.dev>
In-Reply-To: <402475.patch.ff0120edcbc9@nixpkgs.nixlore.dev>
References: <402475@nixpkgs.nixlore.dev> <402475.patch.ff0120edcbc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402475#discussion_r2067587050
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dumphfdl/package.nix b/pkgs/by-name/du/dumphfdl/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    libacars
> +  ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +

```suggestion

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];

  passthru.updateScript = nix-update-script { };

```
