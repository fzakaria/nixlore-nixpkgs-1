From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hare: unstable-2023-10-23 -> unstable-2023-11-27; harec: unstable-2023-10-22 -> unstable-2023-11-29
Date: Sun, 03 Dec 2023 20:26:20 +0000
Message-ID: <271476.rc1413200813@nixpkgs.nixlore.dev>
In-Reply-To: <271476.rc1413179117@nixpkgs.nixlore.dev>
References: <271476@nixpkgs.nixlore.dev> <271476.rc1413179117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271476#discussion_r1413200813
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    '';
> +
> +  setupHook = ./setup-hook.sh;
> +
> +  meta = {
> +    homepage = "https://harelang.org/";
> +    description =
> +      "A systems programming language designed to be simple, stable, and robust";

Updated the description.
