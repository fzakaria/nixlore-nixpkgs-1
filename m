From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `strictDeps`
Date: Wed, 05 Feb 2025 05:31:38 +0000
Message-ID: <354949.rc1942268999@nixpkgs.nixlore.dev>
In-Reply-To: <354949.rc1864855568@nixpkgs.nixlore.dev>
References: <354949@nixpkgs.nixlore.dev> <354949.rc1864855568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354949#discussion_r1942268999
X-GitHub-Login: tobim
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

I moved the new text into a section of the reference now.
