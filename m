From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchtor: init
Date: Sun, 08 Jun 2025 08:42:00 +0000
Message-ID: <414912.rc2134539848@nixpkgs.nixlore.dev>
In-Reply-To: <414912.patch.41eaa7455ba6@nixpkgs.nixlore.dev>
References: <414912@nixpkgs.nixlore.dev> <414912.patch.41eaa7455ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414912#discussion_r2134539848
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -945,3 +945,29 @@ fetchtorrent {
>  - `config`: When using `transmission` as the `backend`, a json configuration can
>    be supplied to transmission. Refer to the [upstream documentation](https://github.com/transmission/transmission/blob/main/docs/Editing-Configuration-Files.md) for information on how to configure.
>  
> +## `fetchtor` {#fetchtor}
> +
> +`fetchtor` proxies HTTP requests over a temporary Tor process, allowing `.onion` addresses to be accessed. By default, it behaves like `fetchgit`, `fetchzip`, or `fetchurl`, depending on parameters, but the underlying fetcher can be any fetcher that handles the `ALL_PROXY` and `NO_PROXY` environment variables the same way that curl does.
> +
> +```nix

This should be an example block. Otherwise docs look very good!
