From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] vscode-extensions: format using nixfmt-rfc-style
Date: Sun, 21 Apr 2024 13:24:47 +0000
Message-ID: <305671.rc1573752047@nixpkgs.nixlore.dev>
In-Reply-To: <305671.rc1573742940@nixpkgs.nixlore.dev>
References: <305671@nixpkgs.nixlore.dev> <305671.rc1573742940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305671#discussion_r1573752047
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

You can make this alphabetical ordering a separate commit. And then, use nixfmt after.
Sorry about the extra work. And failing to communicate things properly/in advance.
