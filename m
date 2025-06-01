From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyrefly: init at 0.17.1
Date: Sun, 01 Jun 2025 22:27:16 +0000
Message-ID: <412863.rc2119660503@nixpkgs.nixlore.dev>
In-Reply-To: <412863.rc2119658247@nixpkgs.nixlore.dev>
References: <412863@nixpkgs.nixlore.dev> <412863.rc2119658247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412863#discussion_r2119660503
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  maturin,
> +}:
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "pyrefly";
> +  version = "0.17.1";
> +  format = "pyproject";
> +
> +  src = fetchPypi {

@pluiedev Thanks. I commented something. Not sure how good it is: https://github.com/NixOS/nixpkgs/pull/412863/commits/37d02cd49909ce81f1c71cfd40360093a794865d

Edit: Sorry, spoke too soon again; saw you approved the changes. Thanks a lot. 😊
