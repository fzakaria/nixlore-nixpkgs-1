From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocserv: 1.2.4 -> 1.3.0
Date: Sun, 30 Mar 2025 13:32:44 +0000
Message-ID: <384043.rc2020159589@nixpkgs.nixlore.dev>
In-Reply-To: <384043.patch.ad1476736b98@nixpkgs.nixlore.dev>
References: <384043@nixpkgs.nixlore.dev> <384043.patch.ad1476736b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384043#discussion_r2020159589
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocserv/package.nix b/pkgs/by-name/oc/ocserv/package.nix
> @@ -14,21 +15,20 @@
> [...]
> +  version = "1.3.0";
>  
>    src = fetchFromGitLab {
>      owner = "openconnect";
>      repo = "ocserv";
> -    rev = version;
> -    hash = "sha256-IYiYC9oAw35YjpptUEnhuZQqoDevku25r7qi6SG8xtk=";
> +    tag = version;

```suggestion
    tag = finalAttrs.version;
```
