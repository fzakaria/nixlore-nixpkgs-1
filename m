From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Mon, 22 Jul 2024 20:27:27 +0000
Message-ID: <328519.rc1687104647@nixpkgs.nixlore.dev>
In-Reply-To: <328519.patch.214032e12172@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.patch.214032e12172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1687104647
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/package.nix b/pkgs/by-name/en/encore/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  postInstall = let
> +    go = callPackage ./go.nix {};
> +    tsParser = callPackage ./tsparser.nix {
> +      inherit src version;
> +
> +      runtimesPath = "${placeholder "out"}/share/runtimes";
> +    };

Nice!! 👍
