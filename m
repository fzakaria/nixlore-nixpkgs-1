From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.cirq: 1.4.1-unstable-2024-09-21 -> 1.5.0
Date: Sat, 17 May 2025 03:15:06 +0000
Message-ID: <407718.rc2093862828@nixpkgs.nixlore.dev>
In-Reply-To: <407718.rc2093836469@nixpkgs.nixlore.dev>
References: <407718@nixpkgs.nixlore.dev> <407718.rc2093836469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407718#discussion_r2093862828
X-GitHub-Login: sarahec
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

I asked: https://github.com/quantumlib/TypedUnits/issues/67
