From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] vscode-extensions: format using nixfmt-rfc-style
Date: Sun, 21 Apr 2024 13:12:55 +0000
Message-ID: <305671.rc1573748949@nixpkgs.nixlore.dev>
In-Reply-To: <305671.rc1573742940@nixpkgs.nixlore.dev>
References: <305671@nixpkgs.nixlore.dev> <305671.rc1573742940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305671#discussion_r1573748949
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1,29 +1,30 @@
> [...]
> -, millet
> -, shfmt
> -, typst-lsp
> -, typst-preview
> -, autoPatchelfHook
> -, zlib
> -, stdenv
> +{

It's unrelated to `nixfmt`. I have manually ordered parameters by alphabetical order using `sort`. With the intention of using `sort` to automate checking the alphabetical order of parameters in CI. So, in `unstable ` at present moment, arguments are alphabetically ordered. If you only use `nixfmt` at stable, the issue of continued failing automatic back-ports will keep happening. Because the argument list in unstable is alphabetically ordered at present moment.
