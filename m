From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{exchange-calendars,pyluach}: init
Date: Mon, 28 Apr 2025 17:35:20 +0000
Message-ID: <387403.rc2064163004@nixpkgs.nixlore.dev>
In-Reply-To: <387403.patch.b52c9f78925d@nixpkgs.nixlore.dev>
References: <387403@nixpkgs.nixlore.dev> <387403.patch.b52c9f78925d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387403#discussion_r2064163004
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyluach/default.nix b/pkgs/development/python-modules/pyluach/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +buildPythonPackage {
> +  pname = "pyluach";
> +  version = "2.2.0";
> +  format = "pyproject";
> +  src = fetchFromGitHub {
> +    owner = "simlist";
> +    repo = "pyluach";
> +    rev = "v2.2.0.post1";

I think you should use `v2.2.0` here, if you set `version` to `2.2.0`.
