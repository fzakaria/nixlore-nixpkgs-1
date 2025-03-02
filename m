From: "parrot7483" <parrot7483@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.fstarlang.fstar-vscode-assistant: init at 0.17.1
Date: Sun, 02 Mar 2025 19:11:14 +0000
Message-ID: <385058.rc1976695166@nixpkgs.nixlore.dev>
In-Reply-To: <385058.rc1976687507@nixpkgs.nixlore.dev>
References: <385058@nixpkgs.nixlore.dev> <385058.rc1976687507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385058#discussion_r1976695166
X-GitHub-Login: parrot7483
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/fstarlang.fstar-vscode-assistant/default.nix b/pkgs/applications/editors/vscode/extensions/fstarlang.fstar-vscode-assistant/default.nix
> @@ -0,0 +1,17 @@
> +{ lib, vscode-utils }:
> +
> +vscode-utils.buildVscodeMarketplaceExtension {
> +  mktplcRef = {
> +    name = "fstar-vscode-assistant";
> +    publisher = "FStarLang";
> +    version = "0.17.1";
> +    sha256 = "sha256-8Lbb1XPtcd6JHZnlLRQggbVJfynJaK2DQ/XhHy+3joE=";

Sorry

The first step is always the hardest.
