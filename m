From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitget: init at 0.0.2
Date: Thu, 17 Apr 2025 20:56:36 +0000
Message-ID: <398168.rc2049637107@nixpkgs.nixlore.dev>
In-Reply-To: <398168.patch.65405354df65@nixpkgs.nixlore.dev>
References: <398168@nixpkgs.nixlore.dev> <398168.patch.65405354df65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398168#discussion_r2049637107
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kitget/package.nix b/pkgs/by-name/ki/kitget/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  doCheck = false;
> +  cargoHash = "sha256-RT2sl5p3d4FixtkpuUDLeMmFLN7kceoR3GCD5DW91mY=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +
> +  doInstallCheck = true;
> +  nativeInstallCheck = [ versionCheckHook ];

#399584
```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
```
