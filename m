From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.typer: switch to fetchFromGitHub, cleanup
Date: Fri, 15 Aug 2025 18:01:48 +0000
Message-ID: <389535.rc2279601952@nixpkgs.nixlore.dev>
In-Reply-To: <389535.rc2279133648@nixpkgs.nixlore.dev>
References: <389535@nixpkgs.nixlore.dev> <389535.rc2279133648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389535#discussion_r2279601952
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
> @@ -2,29 +2,37 @@
> [...]
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-qy+rR1M6gTxJ/h8WsaNw/VgZCZwAsRngYz32XyIUS6U=";
> +  src = fetchFromGitHub {
> +    owner = "fastapi";
> +    repo = "typer";
> +    tag = version;
> +    hash = "sha256-9YukmX16fn5u7N9K9fUqZsAzKjio4bl70gHNmsYuQxo";

Weird indeed. It has been bumped since then, so no need to open a PR to fix this mistake.
