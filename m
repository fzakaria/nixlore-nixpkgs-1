From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.strip-tags: Init at 0.5.1
Date: Sun, 02 Feb 2025 21:38:58 +0000
Message-ID: <375957.rc1938585742@nixpkgs.nixlore.dev>
In-Reply-To: <375957.patch.3442181eb988@nixpkgs.nixlore.dev>
References: <375957@nixpkgs.nixlore.dev> <375957.patch.3442181eb988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375957#discussion_r1938585742
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/strip-tags/package.nix b/pkgs/by-name/st/strip-tags/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    click
> +    html5lib
> +  ];
> +
> +  nativeCheckInputs = with python3Packages; [
> +    pytestCheckHook
> +    pyyaml
> +  ];

```suggestion
    pyyaml
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];

```
