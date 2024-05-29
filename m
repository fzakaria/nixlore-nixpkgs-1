From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Wed, 29 May 2024 18:20:05 +0000
Message-ID: <314440.rc1619305982@nixpkgs.nixlore.dev>
In-Reply-To: <314440.rc1618502668@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev> <314440.rc1618502668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#discussion_r1619305982
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/radicle.nix b/nixos/tests/radicle.nix
> @@ -0,0 +1,187 @@
> [...]
> +        settings = {
> +          preferredSeeds = [];
> +          node = {
> +            peers = {
> +              type = "dynamic";
> +              # Remove noisy messages "Not enough available peers to connect to"
> +              # in driverInteractive
> +              target = 0;

oh! neat, I did not think about `interactive`
