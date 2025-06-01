From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add documentation for `mkOverride`
Date: Sun, 01 Jun 2025 08:33:32 +0000
Message-ID: <412746.rc2118881745@nixpkgs.nixlore.dev>
In-Reply-To: <412746.rc2118257431@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev> <412746.rc2118257431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746#discussion_r2118881745
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -164,9 +164,54 @@ in
> [...]
> +
> +      writeScript "say-hello-${name}" ''
> +        export PATH=${lib.strings.makeBinPath [hello]}
> +        hello -g "Hello ${name}!"
> +      ''
> +      ```
> +
> +    In another file, call `say-hello.nix` it without worrying about passing all

Fixed.
