From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manim-slides: init at 5.1.3
Date: Sat, 23 Mar 2024 09:33:49 +0000
Message-ID: <298198.rc1536603478@nixpkgs.nixlore.dev>
In-Reply-To: <298198.patch.0eb24887c80c@nixpkgs.nixlore.dev>
References: <298198@nixpkgs.nixlore.dev> <298198.patch.0eb24887c80c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298198#discussion_r1536603478
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manim-slides/default.nix b/pkgs/development/python-modules/manim-slides/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  disabled = pythonOlder "3.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "jeertmans";
> +    repo = "manim-slides";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-WZR95swapT2Fbu6mbuHLjMu3Okq/wKFabzN7xpZw0/g=";

This should just be `hash`, as it is already obvious, that that's a sha256 by the `sha256`  in the hash string.
