From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyrefly: init at 0.17.1
Date: Wed, 04 Jun 2025 21:06:15 +0000
Message-ID: <412863.rc2127440736@nixpkgs.nixlore.dev>
In-Reply-To: <412863.rc2119658029@nixpkgs.nixlore.dev>
References: <412863@nixpkgs.nixlore.dev> <412863.rc2119658029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412863#discussion_r2127440736
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  fetchPypi,
> +  rustPlatform,
> +  maturin,
> +}:
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "pyrefly";
> +  version = "0.17.1";
> +  format = "pyproject";

@dtomvan Thanks. Changed in https://github.com/NixOS/nixpkgs/commit/5c1f314ebb6ddee499d3efc5f25c14d2c8e160f1
