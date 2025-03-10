From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pglive: init at 0.8.2
Date: Mon, 10 Mar 2025 08:03:00 +0000
Message-ID: <383022.rc1986779519@nixpkgs.nixlore.dev>
In-Reply-To: <383022.patch.d07b582d44b7@nixpkgs.nixlore.dev>
References: <383022@nixpkgs.nixlore.dev> <383022.patch.d07b582d44b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383022#discussion_r1986779519
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pglive/default.nix b/pkgs/development/python-modules/pglive/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pglive";
> +  version = "0.8.2";
> +  pyproject = true;
> +
> +  src = fetchPypi {

if you prefer, you can switch back to fetchFromGithub and just use commit of misnamed tag
