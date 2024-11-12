From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daggerfall-unity: init at 1.1.1
Date: Tue, 12 Nov 2024 22:03:05 +0000
Message-ID: <350177.rc1838830569@nixpkgs.nixlore.dev>
In-Reply-To: <350177.rc1838041569@nixpkgs.nixlore.dev>
References: <350177@nixpkgs.nixlore.dev> <350177.rc1838041569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350177#discussion_r1838830569
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +  stdenv,
> +  vulkan-loader,
> +  pname ? "daggerfall-unity",
> +  includeUnfree ? false,
> +}:
> +let
> +  docFiles =
> +    [

Not sure. If you think it'll be easier to understand, feel free to suggest a refactor. Otherwise I'd prefer to get this first version in.
