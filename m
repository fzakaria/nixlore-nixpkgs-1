From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] datalad-gooey: init at unstable-2024-02-20
Date: Tue, 23 Jul 2024 20:38:37 +0000
Message-ID: <329403.rc1688687718@nixpkgs.nixlore.dev>
In-Reply-To: <329403.patch.e89304a6e803@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev> <329403.patch.e89304a6e803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403#discussion_r1688687718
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

Why only >=3.12?

https://github.com/datalad/datalad-next/blob/4cefc66b343ecb849615e594fb6917241625806c/setup.cfg#L15
