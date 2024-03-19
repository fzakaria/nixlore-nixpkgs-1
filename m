From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-copilot: init at 0.5.4-beta
Date: Tue, 19 Mar 2024 21:33:32 +0000
Message-ID: <297073.rc1531144770@nixpkgs.nixlore.dev>
In-Reply-To: <297073.patch.96157bbc2fe7@nixpkgs.nixlore.dev>
References: <297073@nixpkgs.nixlore.dev> <297073.patch.96157bbc2fe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297073#discussion_r1531144770
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-copilot/package.nix b/pkgs/by-name/gh/gh-copilot/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    install -m755 -D $src $out/bin/gh-copilot
> +  '';
> +
> +  meta = with lib; {

Tips:

1. Remove `with libs;`
2. Keep attributes sorted alphabetically
