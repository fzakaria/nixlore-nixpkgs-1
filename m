From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/licenses: add aml
Date: Thu, 27 Mar 2025 08:54:20 +0000
Message-ID: <393643.rc2015988092@nixpkgs.nixlore.dev>
In-Reply-To: <393643.patch.fa165c6452c3@nixpkgs.nixlore.dev>
References: <393643@nixpkgs.nixlore.dev> <393643.patch.fa165c6452c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393643#discussion_r2015988092
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -95,6 +95,12 @@ lib.mapAttrs mkLicense ({
>      free = false;
>    };
>  
> +  aml = {
> +    spdxId = "AML";
> +    fullName = "Apple MIT License";
> +    free = true;

```suggestion
```

It is assumed to be free here.
