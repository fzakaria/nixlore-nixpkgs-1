From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] datalad-gooey: init at unstable-2024-02-20
Date: Wed, 24 Jul 2024 20:25:01 +0000
Message-ID: <329403.rc1690382346@nixpkgs.nixlore.dev>
In-Reply-To: <329403.rc1688687718@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev> <329403.rc1688687718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403#discussion_r1690382346
X-GitHub-Login: renesat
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

Then we need to fix it. Maybe change to nix version like there https://github.com/NixOS/nixpkgs/pull/326737 ?
