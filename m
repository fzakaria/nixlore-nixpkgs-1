From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.esbenp.prettier-vscode: fix path to `prettier`
Date: Thu, 05 Jun 2025 14:10:50 +0000
Message-ID: <414187.rc2128957656@nixpkgs.nixlore.dev>
In-Reply-To: <414187.patch.957e95887b53@nixpkgs.nixlore.dev>
References: <414187@nixpkgs.nixlore.dev> <414187.patch.957e95887b53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414187#discussion_r2128957656
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/robocorp.robotframework-lsp/default.nix b/pkgs/applications/editors/vscode/extensions/robocorp.robotframework-lsp/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  vscode-utils,
> +}:
> +vscode-utils.buildVscodeMarketplaceExtension {
> +  mktplcRef = {
> +    name = "robotframework-lsp";
> +    publisher = "robocorp";
> +    version = "1.13.0";
> +    hash = "";

??
