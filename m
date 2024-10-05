From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/authentik: init module, authentik: 2024.6.4 -> 2024.8.3
Date: Sat, 05 Oct 2024 09:47:54 +0000
Message-ID: <345940.rc1788550441@nixpkgs.nixlore.dev>
In-Reply-To: <345940.rc1786472316@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev> <345940.rc1786472316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940#discussion_r1788550441
X-GitHub-Login: jvanbruegge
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

There is no tag or release (or even commit) for this version on github and fetchpypi can also not download it
