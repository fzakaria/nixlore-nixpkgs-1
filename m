From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: Allow passing `{host,build}Platform` directly + Nixpkgs fn docs
Date: Sat, 21 Nov 2026 17:57:06 +0000
Message-ID: <324614.rc4654175357@nixpkgs.nixlore.dev>
In-Reply-To: <324614.patch.96898b50f72b@nixpkgs.nixlore.dev>
References: <324614@nixpkgs.nixlore.dev> <324614.patch.96898b50f72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324614#discussion_r4654175357
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/as-a-function.chapter.md b/doc/using/as-a-function.chapter.md
> @@ -0,0 +1,186 @@
> [...]
> +
> +- `buildPlatform` (default: value of `hostPlatform`) is the platform on which the derivation's [`builder`](https://nix.dev/manual/nix/latest/store/derivation/#builder) process will run.
> +
> +  If you are not cross-compiling, the default value is all you need.
> +
> +  Nix checks that its builds run on the right type of machine, and it can [dispatch builds to configured hosts](https://nix.dev/manual/nix/latest/advanced-topics/distributed-builds.html) so that "building on" is transparent to users once declared. It does so using the derivation [`system` attribute], whose value comes from `buildPlatform`.
> +
> +  Values are specified in the same formats as `hostPlatform`.

Same here.
