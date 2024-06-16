From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode-remote.remote-ssh-edit: init at 0.86.0
Date: Sun, 16 Jun 2024 19:23:40 +0000
Message-ID: <317474.rc1641961167@nixpkgs.nixlore.dev>
In-Reply-To: <317474.rc1641908121@nixpkgs.nixlore.dev>
References: <317474@nixpkgs.nixlore.dev> <317474.rc1641908121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317474#discussion_r1641961167
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3118,6 +3118,22 @@ let
>  
>        ms-vscode-remote.remote-ssh = callPackage ./ms-vscode-remote.remote-ssh { };
>  
> +      ms-vscode-remote.remote-ssh-edit = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "remote-ssh-edit";
> +          publisher = "ms-vscode-remote";
> +          version = "0.47.2";

Not sure where I got 0.47.2 from. Will update.
