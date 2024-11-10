From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intentrace: init at 0.2.4
Date: Sun, 10 Nov 2024 09:26:15 +0000
Message-ID: <354843.rc1835637074@nixpkgs.nixlore.dev>
In-Reply-To: <354843.patch.48d9ef212d12@nixpkgs.nixlore.dev>
References: <354843@nixpkgs.nixlore.dev> <354843.patch.48d9ef212d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354843#discussion_r1835637074
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intentrace/package.nix b/pkgs/by-name/in/intentrace/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "intentrace";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-Bsis8tL2xahJT/qAFVbbd/CZ7n8KJYLPTIl1a1WHR4c=";
> +  };
> +
> +  cargoHash = "sha256-pyGcQy7p0+Vqv3Khy1hLgahcOpqnbKKmRLZcKwkvVWw=";
> +
> +  meta = with lib; {

Better to avoid `with lib;`. Add `lib.` below
