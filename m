From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Use lib.withFeature
Date: Sun, 03 Dec 2023 09:32:22 +0000
Message-ID: <269009.rc1413034547@nixpkgs.nixlore.dev>
In-Reply-To: <269009.patch.4a6045a41b9c@nixpkgs.nixlore.dev>
References: <269009@nixpkgs.nixlore.dev> <269009.patch.4a6045a41b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269009#discussion_r1413034547
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -329,14 +329,16 @@ mkDerivation (finalAttrs: {
> [...]
> +    (lib.withFeature withNativeCompilation "native-compilation")
> +    (lib.withFeature withImageMagick "imagemagick")
> +    (lib.withFeature withSmallJaDic "small-ja-dic")
> +    (lib.withFeature withTreeSitter "tree-sitter")
> +    (lib.withFeature withXinput2 "xinput2")
> +    (lib.withFeature withXwidgets "xwidgets")
> +  ]
>    ;

Nit: 

```suggestion
  ];
```
