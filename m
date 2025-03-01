From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ctestCheckHook: init, {pdal,gifticlib,zynaddsubfx}: migrate to ctestCheckHook
Date: Sat, 01 Mar 2025 09:09:24 +0000
Message-ID: <379426.rc1976370528@nixpkgs.nixlore.dev>
In-Reply-To: <379426.patch.00b1aef96b1c@nixpkgs.nixlore.dev>
References: <379426@nixpkgs.nixlore.dev> <379426.patch.00b1aef96b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379426#discussion_r1976370528
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/cmake.section.md b/doc/hooks/cmake.section.md
> @@ -33,3 +33,21 @@ The default value is `build`.
>  #### `dontUseCmakeConfigure` {#dont-use-cmake-configure}
>  
>  When set to true, don't use the predefined `cmakeConfigurePhase`.
> +
> +## Controlling CTest invocation {#cmake-ctest}
> +
> +By default tests are run by make in [`checkPhase`](#ssec-check-phase) or by [ninja](#ninja) if `ninja` is
> +available in `nativeBuildInput`. Makefile and Ninja generators produce the `test` target, which invokes `ctest` under the hood.

Typo, should be `nativeBuildInputs`
