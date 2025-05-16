From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openwebrx: 1.2.2 -> 1.2.82, switch to github.com/luarvique fork
Date: Fri, 16 May 2025 20:08:21 +0000
Message-ID: <401555.rc2093619592@nixpkgs.nixlore.dev>
In-Reply-To: <401555.patch.67d074059d57@nixpkgs.nixlore.dev>
References: <401555@nixpkgs.nixlore.dev> <401555.patch.67d074059d57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401555#discussion_r2093619592
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycsdreti/default.nix b/pkgs/development/python-modules/pycsdreti/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pycsdr,
> +  fftw,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pycsdreti";
> +  version = "0.1.0-dev";
> +  format = "setuptools";

This should ideally use `pyproject = true` and not the legacy builder
