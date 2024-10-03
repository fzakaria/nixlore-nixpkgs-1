From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/authentik: init module, authentik: 2024.6.4 -> 2024.8.3
Date: Thu, 03 Oct 2024 15:53:00 +0000
Message-ID: <345940.rc1786472316@nixpkgs.nixlore.dev>
In-Reply-To: <345940.patch.4c2851f71593@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev> <345940.patch.4c2851f71593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940#discussion_r1786472316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drf-orjson-renderer/default.nix b/pkgs/development/python-modules/drf-orjson-renderer/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +}:
> +
> +buildPythonPackage {
> +  pname = "drf-orjson-renderer";
> +  version = "1.7.3";
> +  pyproject = true;
> +
> +  src = fetchzip {

Please use fetchpypi or download the source from github
