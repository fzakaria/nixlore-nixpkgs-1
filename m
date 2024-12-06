From: "NateEag" <NateEag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `strictDeps`
Date: Fri, 06 Dec 2024 14:34:54 +0000
Message-ID: <354949.rc1873436455@nixpkgs.nixlore.dev>
In-Reply-To: <354949.rc1864855568@nixpkgs.nixlore.dev>
References: <354949@nixpkgs.nixlore.dev> <354949.rc1864855568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354949#discussion_r1873436455
X-GitHub-Login: NateEag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -206,6 +206,15 @@ For example, software using Wayland usually needs the `wayland` library at runti
>  But it also executes the `wayland-scanner` program as part of the build to generate code, so `wayland` should also be added to `nativeBuildInputs`.
>  :::
>  
> +::: {.note}
> +When using native compilation, `stdenv` is lenient towards incorrect uses of `buildInputs` and `nativeBuildInputs`.

As someone who wound up at this PR trying to understand what `strictDeps` does, I think both of these are good suggestions. :+1:
