From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode-remote.remote-ssh-edit: init at 0.86.0
Date: Sun, 16 Jun 2024 15:43:24 +0000
Message-ID: <317474.rc1641908121@nixpkgs.nixlore.dev>
In-Reply-To: <317474.patch.8d39694f20ad@nixpkgs.nixlore.dev>
References: <317474@nixpkgs.nixlore.dev> <317474.patch.8d39694f20ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317474#discussion_r1641908121
X-GitHub-Login: superherointj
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

```suggestion
          version = "0.86.0";
```
Marketplace version is at `0.86.0`. Is version right?

![image](https://github.com/NixOS/nixpkgs/assets/5861043/92673463-49a2-45fa-b6ef-60083ed84ee0)

https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-ssh-edit
