From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lstr: init at 0.2.0
Date: Wed, 18 Jun 2025 14:46:29 +0000
Message-ID: <417878.rc2154809493@nixpkgs.nixlore.dev>
In-Reply-To: <417878.patch.463d6bae2547@nixpkgs.nixlore.dev>
References: <417878@nixpkgs.nixlore.dev> <417878.patch.463d6bae2547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417878#discussion_r2154809493
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lstr/package.nix b/pkgs/by-name/ls/lstr/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  buildInputs = [
> +    libgit2
> +    openssl
> +    zlib
> +  ];
> +
> +  nativeCheckInputs = [ git ];

I guess this is enough?

```suggestion
  nativeCheckInputs = [ gitMinimal ];
```
