From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Feat/build deno package
Date: Thu, 15 May 2025 20:06:45 +0000
Message-ID: <407434.rc2091884548@nixpkgs.nixlore.dev>
In-Reply-To: <407434.rc2091883283@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev> <407434.rc2091883283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434#discussion_r2091884548
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -871,6 +871,251 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +It's possible to compile a Deno project to a single binary using `deno compile`.
> +The binary will be named like the `.name` property in `deno.json`, if available,
> +or the `name` attribute of the derivation.
> +
> +Related options:
> +
> +* `hostPlatform`: The [host platform](#ssec-cross-platform-parameters) the binary is built for. Defaults to `builtins.currentSystem`.
> +Supported are `"x86_64-darwin", "aarch64-darwin", "x86_64-linux", "aarch64-linux"`.

Also please indent stuff inside the list item, and please check the rendering with `nix-shell doc --run devmode` to make sure looks the way you think it does. Markdown is the devil's language, it accepts all strings.
