From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mactop: init at 0.1.8
Date: Mon, 03 Jun 2024 14:43:51 +0000
Message-ID: <316685.rc1624587218@nixpkgs.nixlore.dev>
In-Reply-To: <316685.rc1624194277@nixpkgs.nixlore.dev>
References: <316685@nixpkgs.nixlore.dev> <316685.rc1624194277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316685#discussion_r1624587218
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mactop/package.nix b/pkgs/by-name/ma/mactop/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildGoModule rec {
> +  pname = "mactop";
> +  version = "0.1.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "context-labs";
> +    repo = "mactop";
> +    rev = "refs/tags/v${version}";

Yes, it works, but I like that prefix.
The repository may have a `v${version}` branch, so I prefer to add `refs/tags/`.
