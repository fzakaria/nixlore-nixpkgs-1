From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for `pkgs.{substitute,substituteAll,substituteAllFiles}`
Date: Wed, 31 Jul 2024 15:30:49 +0000
Message-ID: <326383.rc1698717509@nixpkgs.nixlore.dev>
In-Reply-To: <326383.rc1694997656@nixpkgs.nixlore.dev>
References: <326383@nixpkgs.nixlore.dev> <326383.rc1694997656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1698717509
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -0,0 +1,99 @@
> [...]
> +  ];
> +}
> +```
> +
> +## `pkgs.substituteAll` {#pkgs-substituteall}
> +
> +`pkgs.substituteAll` substitutes all instances of `@varName@` (`@`s included)
> +in file file `src` with the value of the corresponding environment variable. As

Still there
