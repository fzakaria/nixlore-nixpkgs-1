From: "patwid" <patwid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hareThirdParty.hare-ssh: init at unstable-2023-11-16
Date: Mon, 15 Jan 2024 19:53:08 +0000
Message-ID: <276437.rc1452705412@nixpkgs.nixlore.dev>
In-Reply-To: <276437.rc1450179068@nixpkgs.nixlore.dev>
References: <276437@nixpkgs.nixlore.dev> <276437.rc1450179068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276437#discussion_r1452705412
X-GitHub-Login: patwid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/hare-third-party/hare-ssh/default.nix b/pkgs/development/hare-third-party/hare-ssh/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    export BINOUT="$NIX_BUILD_TOP/.bin"
> +
> +    makeFlagsArray+=(
> +      PREFIX="${builtins.placeholder "out"}"
> +    )
> +
> +    runHook postConfigure
> +  '';

Applied
