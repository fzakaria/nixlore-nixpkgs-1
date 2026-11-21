From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: Allow passing `{host,build}Platform` directly + Nixpkgs fn docs
Date: Sat, 21 Nov 2026 17:56:52 +0000
Message-ID: <324614.rc4654173477@nixpkgs.nixlore.dev>
In-Reply-To: <324614.patch.96898b50f72b@nixpkgs.nixlore.dev>
References: <324614@nixpkgs.nixlore.dev> <324614.patch.96898b50f72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324614#discussion_r4654173477
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/as-a-function.chapter.md b/doc/using/as-a-function.chapter.md
> @@ -0,0 +1,186 @@
> [...]
> +If you run Nix in pure mode, or if you work with expressions for multiple host platforms, use `hostPlatform` for native compilation (locally or on a remote machine), and both `hostPlatform` and `buildPlatform` for cross compilation.
> +
> +### `hostPlatform` and `buildPlatform` {#sec-nixpkgs-arguments-platforms}
> +
> +- `hostPlatform` is the platform for which the package set is built.
> +  This means that the binaries in the outputs are compatible with `hostPlatform`.
> +
> +  You may specify this as a cpu-os string, such as `"x86_64-linux"`, or `aarch64-darwin`, or you can pass a more detailed platform object as produced with `lib.systems`.

Is this sentence part of the `-` enumerated list? What's with the line separation?
