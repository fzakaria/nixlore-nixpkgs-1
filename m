From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.execnet: adopt; modernize
Date: Sun, 16 Jun 2024 20:52:31 +0000
Message-ID: <319170.rc1641977436@nixpkgs.nixlore.dev>
In-Reply-To: <319170.patch.ddafc2b4641b@nixpkgs.nixlore.dev>
References: <319170@nixpkgs.nixlore.dev> <319170.patch.ddafc2b4641b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319170#discussion_r1641977436
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/execnet/default.nix b/pkgs/development/python-modules/execnet/default.nix
> @@ -57,11 +57,11 @@ buildPythonPackage rec {
> [...]
> +  meta = {
>      description = "Distributed Python deployment and communication";
>      homepage = "https://execnet.readthedocs.io/";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ ];
> +    changelog = "https://github.com/pytest-dev/execnet/blob/v${version}/CHANGELOG.rst";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ getchoo ];

I would rather keep meta attributes sorted alphabetically.
