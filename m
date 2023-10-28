From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linode-cli: 5.26.1 -> 5.45.0
Date: Sat, 28 Oct 2023 06:06:22 +0000
Message-ID: <263074.rc1375180370@nixpkgs.nixlore.dev>
In-Reply-To: <263074.patch.d200fd643067@nixpkgs.nixlore.dev>
References: <263074@nixpkgs.nixlore.dev> <263074.patch.d200fd643067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263074#discussion_r1375180370
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/linode-cli/default.nix b/pkgs/tools/virtualization/linode-cli/default.nix
> @@ -24,12 +27,13 @@ in
>  
>  buildPythonApplication rec {
>    pname = "linode-cli";
> -  version = "5.26.1";
> +  version = "5.45.0";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
