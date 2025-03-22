From: "StefanoDeVuono" <StefanoDeVuono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus: 3.2.0 -> 5.2.0
Date: Sat, 22 Mar 2025 07:06:10 +0000
Message-ID: <385730.rc2008698851@nixpkgs.nixlore.dev>
In-Reply-To: <385730.rc2007409105@nixpkgs.nixlore.dev>
References: <385730@nixpkgs.nixlore.dev> <385730.rc2007409105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385730#discussion_r2008698851
X-GitHub-Login: StefanoDeVuono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix
> @@ -34,6 +34,18 @@ let
> [...]
> +    version = "3.2.0";
> +
> +    src = fetchFromGitHub {
> +      owner = "jupyter-xeus";
> +      repo = "xeus";
> +      version = "3.2.0";
> +      sha256 = "sha256-D/dJ0SHxTHJw63gHD6FRZS7O2TVZ0voIv2mQASEjLA8=";
> +    };

This line causes an error:
```
error: undefined variable 'xlt'
```

What is `xlt`? I couldn't find any other references to it in nixpkgs.
