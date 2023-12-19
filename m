From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oterm: init at 0.1.17
Date: Tue, 19 Dec 2023 07:06:40 +0000
Message-ID: <274759.rc1430999936@nixpkgs.nixlore.dev>
In-Reply-To: <274759.r1788226086@nixpkgs.nixlore.dev>
References: <274759@nixpkgs.nixlore.dev> <274759.r1788226086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274759#discussion_r1430999936
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oterm/default.nix b/pkgs/development/python-modules/oterm/default.nix
> @@ -0,0 +1,42 @@
> +{ stdenv, lib, buildPythonPackage, fetchFromGitHub
> +, poetry-core, textual, typer, python-dotenv, httpx
> +, aiosql, aiosqlite, pyperclip, packaging
> +, ruff, black, pytest, pytest-asyncio, textual-dev, aiohttp }:

Could you please put one item per line for maintainability?
