From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turn-rs: init at 3.1.0
Date: Fri, 13 Sep 2024 01:49:08 +0000
Message-ID: <338928.rc1758049777@nixpkgs.nixlore.dev>
In-Reply-To: <338928.patch.1a742a9f8022@nixpkgs.nixlore.dev>
References: <338928@nixpkgs.nixlore.dev> <338928.patch.1a742a9f8022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338928#discussion_r1758049777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turn-rs/package.nix b/pkgs/by-name/tu/turn-rs/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mycrl";
> +    repo = "turn-rs";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-C+vC3WnLV4z6NFVw0a9wh7AcrKMF5MCXqpxsmN9jpyA=";
> +  };
> +
> +  passthru.updateScript = nix-update-script { };

passthru should be the second last before meta
