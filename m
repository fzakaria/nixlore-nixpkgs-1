From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytcc: 2.6.1 -> 2.7.2
Date: Sat, 21 Jun 2025 18:23:15 +0000
Message-ID: <414124.rc2160110125@nixpkgs.nixlore.dev>
In-Reply-To: <414124.patch.925f6afe25c5@nixpkgs.nixlore.dev>
References: <414124@nixpkgs.nixlore.dev> <414124.patch.925f6afe25c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414124#discussion_r2160110125
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytcc/package.nix b/pkgs/by-name/yt/ytcc/package.nix
> @@ -8,34 +8,31 @@
> [...]
>      wcwidth
> +    defusedxml
>    ];
>  
> -  nativeCheckInputs = with python3Packages; [
> -    pytestCheckHook
> -  ];
> +  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];

```suggestion
  versionCheckProgramArg = "--version";

```
