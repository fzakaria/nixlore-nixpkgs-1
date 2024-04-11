From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyright: repackage using buildNpmPackage
Date: Thu, 11 Apr 2024 07:35:31 +0000
Message-ID: <302680.rc1560572296@nixpkgs.nixlore.dev>
In-Reply-To: <302680.rc1560015501@nixpkgs.nixlore.dev>
References: <302680@nixpkgs.nixlore.dev> <302680.rc1560015501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302680#discussion_r1560572296
X-GitHub-Login: kalekseev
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

Did the commit split, as for extension split I don't use vscode so that would require me to learn its ecosystem first I don't have time for that, sorry.
