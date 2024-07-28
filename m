From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs updater: trivialBuild -> melpaBuild
Date: Sun, 28 Jul 2024 11:01:50 +0000
Message-ID: <329008.rc1694221643@nixpkgs.nixlore.dev>
In-Reply-To: <329008.patch.23e718e21e40@nixpkgs.nixlore.dev>
References: <329008@nixpkgs.nixlore.dev> <329008.patch.23e718e21e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329008#discussion_r1694221643
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix b/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix
> @@ -3,27 +3,30 @@ let
> [...]
> +      version = "0-unstable-2019-06-07";
> +
>        src = pkgs.fetchFromGitHub {
>          owner = "bendlas";
>          repo = "emacs-promise";
>          rev = "4da97087c5babbd8429b5ce62a8323b9b03c6022";
> -        sha256 = "0yin7kj69g4zxs30pvk47cnfygxlaw7jc7chr3b36lz51yqczjsy";
> +        hash = "sha256-XsvPsA/lUzPWyJAdJg9XtD/vLDtk7guG7p+8ZOQ8Nno=";

```suggestion
        hash = "sha256-XsvPsA/lUzPWyJAdJg9XtD/vLDtk7guG7p+8ZOQ8Nno=";
        
        packageRequires = [ epkgs.async ];
```
