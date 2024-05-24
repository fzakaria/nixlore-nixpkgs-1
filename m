From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] ibus-engines.mozc-ut: init at 2.30.5544.102
Date: Fri, 24 May 2024 10:25:00 +0000
Message-ID: <314248.rc1613248825@nixpkgs.nixlore.dev>
In-Reply-To: <314248.patch.dda629ddc87c@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev> <314248.patch.dda629ddc87c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248#discussion_r1613248825
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jp/jp-zip-codes/package.nix b/pkgs/by-name/jp/jp-zip-codes/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "musjj";
> +    repo = "jp-zip-codes";
> +    rev = "7d4142d8081e2114c4b59c3875ce00308268b595";
> +    hash = "sha256-aYovn44FXgBzGxiRZ/nigMCFyFAHkJawtbVIKMCnXpY=";
> +  };
> +
> +  installPhase = ''

Missing `runHook`s
