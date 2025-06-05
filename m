From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: adjust meta descriptions to avoid definite or indefinite articles
Date: Thu, 05 Jun 2025 00:07:18 +0000
Message-ID: <414083.rc2127660259@nixpkgs.nixlore.dev>
In-Reply-To: <414083.patch.22b88ba79d8f@nixpkgs.nixlore.dev>
References: <414083@nixpkgs.nixlore.dev> <414083.patch.22b88ba79d8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414083#discussion_r2127660259
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbus-broker/package.nix b/pkgs/by-name/db/dbus-broker/package.nix
> @@ -39,7 +39,7 @@ let
>        ];
>        inherit buildInputs;
>        meta = meta // {
> -        description = "The C-Util Project is a collection of utility libraries for the C11 language.";
> +        description = "C-Util Project is a collection of utility libraries for the C11 language";

```suggestion
        description = "Collection of utility libraries for the C11 language";
```
