From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-editor: init at 0.3.0
Date: Fri, 06 Sep 2024 14:05:34 +0000
Message-ID: <340033.rc1747183596@nixpkgs.nixlore.dev>
In-Reply-To: <340033.patch.b89805566dde@nixpkgs.nixlore.dev>
References: <340033@nixpkgs.nixlore.dev> <340033.patch.b89805566dde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340033#discussion_r1747183596
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-editor/package.nix b/pkgs/by-name/ni/nix-editor/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-ZWSLW+mFT+Qls2GeVPamispL8ObieXT4tDc1Go5cjL4=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ darwin.Security ];
> +
> +  meta = with lib; {
> +    description = "CLI programm to modify NixOS configuration files";

```suggestion
    description = "CLI program to modify NixOS configuration files";
```
