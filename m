From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] vscode-extensions: format using nixfmt-rfc-style
Date: Sun, 21 Apr 2024 13:56:22 +0000
Message-ID: <305671.rc1573760847@nixpkgs.nixlore.dev>
In-Reply-To: <305671.rc1573742940@nixpkgs.nixlore.dev>
References: <305671@nixpkgs.nixlore.dev> <305671.rc1573742940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305671#discussion_r1573760847
X-GitHub-Login: SebTM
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

Understood, thanks for the input - should be solved now ✌🏻
