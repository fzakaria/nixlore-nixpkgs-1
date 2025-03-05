From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: 2.0.1 -> 2.1.1
Date: Wed, 05 Mar 2025 16:31:06 +0000
Message-ID: <387217.rc1981771486@nixpkgs.nixlore.dev>
In-Reply-To: <387217.patch.166585287555@nixpkgs.nixlore.dev>
References: <387217@nixpkgs.nixlore.dev> <387217.patch.166585287555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387217#discussion_r1981771486
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
> @@ -77,9 +70,11 @@ buildPythonPackage rec {
>        cleo
>        dulwich
>        fastjsonschema
> +      findpython
>        installer
>        keyring
>        packaging
> +      pbs-installer

We also need `pbs-installer.optional-dependencies.download` and `pbs-installer.optional-dependencies.install`.
