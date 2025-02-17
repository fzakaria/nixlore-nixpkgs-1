From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pulumi: 3.122.0 -> 3.152.0
Date: Mon, 17 Feb 2025 10:03:33 +0000
Message-ID: <382594.rc1957949694@nixpkgs.nixlore.dev>
In-Reply-To: <382594.rc1957738913@nixpkgs.nixlore.dev>
References: <382594@nixpkgs.nixlore.dev> <382594.rc1957738913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382594#discussion_r1957949694
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulumi-language-python/package.nix b/pkgs/by-name/pu/pulumi-language-python/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  buildGoModule,
> +  pulumi,
> +  bash,
> +  python3,
> +}:
> +# buildGoModule does not support finalAttrs :(
> +lib.fix (
> +  self:

Just a personal preference that makes iteration on this patch/PR a bit faster. I’ll change it back to `rec` after I add tests for `withPackage`.
