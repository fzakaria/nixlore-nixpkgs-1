From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyright: repackage using buildNpmPackage
Date: Thu, 11 Apr 2024 10:14:50 +0000
Message-ID: <302680.rc1560781043@nixpkgs.nixlore.dev>
In-Reply-To: <302680.rc1560015501@nixpkgs.nixlore.dev>
References: <302680@nixpkgs.nixlore.dev> <302680.rc1560015501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302680#discussion_r1560781043
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -4,7 +4,7 @@
>  , callPackage
>  , vscode-utils
>  , asciidoctor
> -, nodePackages
> +, pyright

Please don't mark issue as 'resolved' while I haven't provided feedback.

Just:

1) Use `callPackage` to call it:

> ms-python.vscode-pylance = callPackage ./ms-python.vscode-pylance { };

2) Copy and paste extension body to a discrete file:

See [example](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/extensions/equinusocio.vsc-material-theme/default.nix).

It's simple.
