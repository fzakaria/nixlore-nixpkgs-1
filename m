From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.strings.concatMapAttrsStringSep: init
Date: Thu, 05 Dec 2024 18:04:02 +0000
Message-ID: <330010.rc1871867407@nixpkgs.nixlore.dev>
In-Reply-To: <330010.patch.b1371135b5db@nixpkgs.nixlore.dev>
References: <330010@nixpkgs.nixlore.dev> <330010.patch.b1371135b5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330010#discussion_r1871867407
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -269,6 +269,37 @@ rec {
> [...]
> +    concatMapAttrsStringSep "\n" (name: value: "${name}: foo-${value}") { a = "0.1.0"; b = "0.2.0"; }
> +    => "a: foo-0.1.0\nb: foo-0.2.0"
> +    ```
> +
> +    :::
> +  */
> +  concatMapAttrsStringSep =
> +    # Separator to add between items

Docs here don't get rendered anymore, check out other functions in this file to see how inputs are declared in the docs string
