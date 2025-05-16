From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.cirq: 1.4.1-unstable-2024-09-21 -> 1.5.0
Date: Fri, 16 May 2025 21:58:26 +0000
Message-ID: <407718.rc2093719238@nixpkgs.nixlore.dev>
In-Reply-To: <407718.rc2093697941@nixpkgs.nixlore.dev>
References: <407718@nixpkgs.nixlore.dev> <407718.rc2093697941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407718#discussion_r2093719238
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typedunits/default.nix b/pkgs/development/python-modules/typedunits/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  numpy,
> +  protobuf,
> +  pyparsing,
> +}:
> +
> +buildPythonPackage {
> +  pname = "typedunits";
> +  version = "unstable-2025-05-09";

What am I not seeing about the version number?
