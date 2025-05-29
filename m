From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pulsar-client: deduplicate derivation, update
Date: Thu, 29 May 2025 00:15:31 +0000
Message-ID: <411870.rc2112954746@nixpkgs.nixlore.dev>
In-Reply-To: <411870.rc2112934156@nixpkgs.nixlore.dev>
References: <411870@nixpkgs.nixlore.dev> <411870.rc2112934156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411870#discussion_r2112954746
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulsar-client/default.nix b/pkgs/development/python-modules/pulsar-client/default.nix
> @@ -1,133 +1,54 @@
> [...]
> -let
> -  version = "3.4.0";
>  
> -  inherit (python) pythonVersion;
> +buildPythonPackage rec {
> +  pname = "pulsar";
> +  version = "3.7.0";
> +  format = "setuptools";

Done
