From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cppcheck: 2.14.1 -> 2.14.2 + reformat
Date: Wed, 19 Jun 2024 19:32:09 +0000
Message-ID: <321091.rc1646625973@nixpkgs.nixlore.dev>
In-Reply-To: <321091.rc1646618699@nixpkgs.nixlore.dev>
References: <321091@nixpkgs.nixlore.dev> <321091.rc1646618699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321091#discussion_r1646625973
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppcheck/package.nix b/pkgs/by-name/cp/cppcheck/package.nix
> @@ -73,13 +82,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    homepage = "http://cppcheck.sourceforge.net";
> +    license = lib.licenses.gpl3Plus;
>      platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [
> +      joachifm
> +      paveloom
> +    ];
>    };

My bad here, but I think the order from the [manual](https://nixos.org/manual/nixpkgs/unstable/#chap-meta) is more appropriate rather that ASCIIbetical (otherwise, I would need to put `longDescription` under `license`).
