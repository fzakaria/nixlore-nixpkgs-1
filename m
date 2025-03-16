From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] build-support/go: support `finalAttrs` through `lib.extendMkDerivation`
Date: Sun, 16 Mar 2025 08:27:58 +0000
Message-ID: <390220.rc1997527387@nixpkgs.nixlore.dev>
In-Reply-To: <390220.rc1997423452@nixpkgs.nixlore.dev>
References: <390220@nixpkgs.nixlore.dev> <390220.rc1997423452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390220#discussion_r1997527387
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -6,392 +6,390 @@
> [...]
> +
> +      # Go linker flags.
> +      ldflags ? [ ],
> +      # Go build flags.
> +      GOFLAGS ? [ ],
> +
> +      ...
> +    }@args':

Done
