From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.cirq: 1.4.1-unstable-2024-09-21 -> 1.5.0
Date: Wed, 21 May 2025 22:13:56 +0000
Message-ID: <407718.rc2101261331@nixpkgs.nixlore.dev>
In-Reply-To: <407718.rc2093836469@nixpkgs.nixlore.dev>
References: <407718@nixpkgs.nixlore.dev> <407718.rc2093836469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407718#discussion_r2101261331
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typedunits/default.nix b/pkgs/development/python-modules/typedunits/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  protobuf,
> +  pyparsing,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage {
> +  pname = "typedunits";
> +  version = "0-unstable-2025-05-09";

I guess we should use `fetchPypi` until there are tags.
