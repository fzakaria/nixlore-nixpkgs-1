From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/opsdroid: init
Date: Fri, 02 Feb 2024 11:11:29 +0000
Message-ID: <274848.rc1475913203@nixpkgs.nixlore.dev>
In-Reply-To: <274848.rc1475902403@nixpkgs.nixlore.dev>
References: <274848@nixpkgs.nixlore.dev> <274848.rc1475902403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274848#discussion_r1475913203
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matrix-nio/default.nix b/pkgs/development/python-modules/matrix-nio/default.nix
> @@ -39,6 +40,21 @@ buildPythonPackage rec {
> [...]
> +      url = "https://github.com/matrix-nio/matrix-nio/commit/5c1a393fa16d5310e458539d64c25e0c2034a025.patch";
> +      hash = "sha256-C39eufMI/HITnElEBpj0jBUIn3m0/XxXdxRdz1fhXhs=";
> +    })
> +    # https://github.com/matrix-nio/matrix-nio/pull/482
> +    (fetchpatch {
> +      url = "https://github.com/matrix-nio/matrix-nio/pull/482/commits/64c646edb918fe7ef57a6f9d76d95c24d3c41c07.patch";
> +      hash = "sha256-SllZV+gBMjqfX9BUD1OrmZpy617c2FO110As9hw5mS0=;";
> +    })

Yes, this PR can stay open for few days and then if something changes, I can remove it, if nothing change, I can do nothing. :)
