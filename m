From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: Add listenAddress
Date: Sat, 20 Jan 2024 16:59:24 +0000
Message-ID: <282339.rc1460548114@nixpkgs.nixlore.dev>
In-Reply-To: <282339.patch.8d956b1725be@nixpkgs.nixlore.dev>
References: <282339@nixpkgs.nixlore.dev> <282339.patch.8d956b1725be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282339#discussion_r1460548114
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -9,6 +9,10 @@ in {
>        enable = lib.mkEnableOption (
>          lib.mdDoc "Server for local large language models"
>        );
> +      listenAddress = lib.mkOption {
> +        type = lib.types.str;
> +        default = "127.0.0.1:11434";

this could be added as well
```suggestion
        description = lib.mdDoc ''
          ...
        '';
```
