From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_omake:_0.10.6_=E2=86=92_0.10.7?=
Date: Mon, 31 Mar 2025 07:15:36 +0000
Message-ID: <394800.rc2020511125@nixpkgs.nixlore.dev>
In-Reply-To: <394800.rc2020462062@nixpkgs.nixlore.dev>
References: <394800@nixpkgs.nixlore.dev> <394800.rc2020462062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394800#discussion_r2020511125
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omake/package.nix b/pkgs/by-name/om/omake/package.nix
> @@ -1,18 +1,20 @@
>  {
>    lib,
>    stdenv,
> -  fetchurl,
> +  fetchFromGitHub,
>    ocaml,
> +  version ? "0.10.7",

It's fine. If you don't like the `finalAttrs`, you could have used a `let...in` too, but honestly, most of the builders now are supporting the `finalAttrs` pattern and I would definitely prioritize it over something else.
