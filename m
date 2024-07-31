From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse-admin: 0.8.7 -> 0.10.0
Date: Wed, 31 Jul 2024 07:47:07 +0000
Message-ID: <307995.rc1698058057@nixpkgs.nixlore.dev>
In-Reply-To: <307995.patch.0b9c6ebea977@nixpkgs.nixlore.dev>
References: <307995@nixpkgs.nixlore.dev> <307995.patch.0b9c6ebea977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307995#discussion_r1698058057
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/synapse-admin/default.nix b/pkgs/tools/admin/synapse-admin/default.nix
> @@ -3,26 +3,31 @@
> [...]
> -  version = "0.8.7";
> +  version = "0.10.0";
>    src = fetchFromGitHub {
>      owner = "Awesome-Technologies";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-kvQBzrCu1sgDccKhr0i2DgDmO5z6u6s+vw5KymttoK4=";
> +    sha256 = "sha256-3MC5PCEwYfZzJy9AW9nHTpvU49Lk6wbYC4Rcv9J9MEg=";

```suggestion
    hash = "sha256-3MC5PCEwYfZzJy9AW9nHTpvU49Lk6wbYC4Rcv9J9MEg=";
```
