From: "iofq" <iofq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] katrain: init at v1.17.0
Date: Wed, 11 Jun 2025 06:18:30 +0000
Message-ID: <408590.rc2139297341@nixpkgs.nixlore.dev>
In-Reply-To: <408590.rc2097642351@nixpkgs.nixlore.dev>
References: <408590@nixpkgs.nixlore.dev> <408590.rc2097642351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408590#discussion_r2139297341
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffpyplayer/default.nix b/pkgs/development/python-modules/ffpyplayer/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +    hash =
> +      if stdenv.isDarwin then
> +        "sha256-mPvggPi8KbOCuLqHxxHPcvqSt3BGWVgsLlTIFU8mlsU="
> +      else
> +        "sha256-+6aibWImMvNe6GNP/JSos0QQJq8NZ7X4v+MwpC4BPFw=";
> +  };
> +

@pilz0 I've added ffpyplayer arm64 wheels upstream and referenced them in this PR, would you like to take another look?
