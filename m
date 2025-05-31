From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python313Packages.atopile: 0.2.69 -> 0.11.2
Date: Sat, 31 May 2025 03:43:54 +0000
Message-ID: <393261.rc2117164800@nixpkgs.nixlore.dev>
In-Reply-To: <393261.rc2117159684@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev> <393261.rc2117159684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261#discussion_r2117164800
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atopile-easyeda2ato/default.nix b/pkgs/development/python-modules/atopile-easyeda2ato/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  hatchling,
> +  hatch-vcs,
> +  pydantic,
> +  requests,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "atopile-easyeda2ato";

I found an old nix expression online that packaged the now gone https://github.com/atopile/easyeda2ato, could it be connected?
