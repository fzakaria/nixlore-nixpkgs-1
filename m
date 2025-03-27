From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.swh-*: init
Date: Thu, 27 Mar 2025 15:44:07 +0000
Message-ID: <315400.rc2016979095@nixpkgs.nixlore.dev>
In-Reply-To: <315400.patch.02d6bc8d89f7@nixpkgs.nixlore.dev>
References: <315400@nixpkgs.nixlore.dev> <315400.patch.02d6bc8d89f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315400#discussion_r2016979095
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swh-core/default.nix b/pkgs/development/python-modules/swh-core/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +  disabledTestPaths = [
> +    # ModuleNotFoundError: No module named 'aiohttp_utils'
> +    "swh/core/api/tests/test_async.py"
> +    "swh/core/api/tests/test_rpc_server_asynchronous.py"
> +    # ModuleNotFoundError: No module named 'systemd'
> +    "swh/core/tests/test_logger.py"
> +    # ModuleNotFoundError: No module named 'psycopg_pool'
> +    "swh/core/db/tests"

Available as `psycopg.optional-dependencies.pool`
