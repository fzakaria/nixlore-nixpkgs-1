From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake-cli: 3.2.2 -> 3.4.1
Date: Sun, 23 Feb 2025 04:45:27 +0000
Message-ID: <375876.rc1966669669@nixpkgs.nixlore.dev>
In-Reply-To: <375876.patch.1e53f7dd9aa3@nixpkgs.nixlore.dev>
References: <375876@nixpkgs.nixlore.dev> <375876.patch.1e53f7dd9aa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375876#discussion_r1966669669
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
> @@ -54,18 +54,17 @@ python3Packages.buildPythonApplication rec {
>    pytestFlagsArray = [
>      "-n"
>      "$NIX_BUILD_CORES"
> -    "--snapshot-warn-unused" # Turn unused snapshots into a warning and not a failure
> +    "--snapshot-update"

That's like not running the tests at all.
