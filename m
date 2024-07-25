From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] datalad-gooey: init at unstable-2024-02-20
Date: Thu, 25 Jul 2024 06:39:01 +0000
Message-ID: <329403.rc1690893778@nixpkgs.nixlore.dev>
In-Reply-To: <329403.rc1688687718@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev> <329403.rc1688687718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403#discussion_r1690893778
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  webdavclient3,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "datalad-next";
> +  version = "1.5.0";
> +  pyproject = true;
> +  disabled = pythonOlder "3.12";

Good idea, moved `datalad` to `python3Packages` and removed `versioneer.py` from `datalad-next` and `datalad`.
