From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Sat, 25 Nov 2023 08:27:35 +0000
Message-ID: <269551.rc1404800942@nixpkgs.nixlore.dev>
In-Reply-To: <269551.patch.0863f6d2da0b@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.patch.0863f6d2da0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1404800942
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/stub-ld.nix b/nixos/modules/config/stub-ld.nix
> @@ -0,0 +1,75 @@
> [...]
> +    because NixOS, by design, does not have a global library path.
> +
> +    There are several solutions available:
> +
> +    1. If the program is packaged in nixpkgs, use that version.
> +
> +    2. Write a nix expression for the program to package it
> +       yourself. There are 3 approaches to this:

```suggestion
       yourself. There are multiple approaches to this:
```

Don't hard code list length, this will just entail maintenance overhead in the future.
