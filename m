From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Init deno language support
Date: Thu, 11 Jul 2024 07:39:13 +0000
Message-ID: <326003.rc1673553929@nixpkgs.nixlore.dev>
In-Reply-To: <326003.patch.4dee08af9c2b@nixpkgs.nixlore.dev>
References: <326003@nixpkgs.nixlore.dev> <326003.patch.4dee08af9c2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326003#discussion_r1673553929
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lesskey/package.nix b/pkgs/by-name/le/lesskey/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  buildDenoApplication,
> +  lib,
> +  fetchFromGitHub,
> +  ...
> +}:
> +buildDenoApplication rec {

I think it would be ideal to support the `buildDenoApplication (finalAttrs: {` pattern. It's not the expected behavior yet but nice to have. Here is an example of a conversion of `buildGoModule`: https://github.com/NixOS/nixpkgs/pull/321791/files
