From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Fri, 09 Aug 2024 12:05:01 +0000
Message-ID: <286496.rc1711343105@nixpkgs.nixlore.dev>
In-Reply-To: <286496.rc1704207771@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev> <286496.rc1704207771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1711343105
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-workflow/default.nix b/pkgs/development/python-modules/pytest-workflow/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  nativeBuildInputs = [
> +    setuptools
> +    wheel
> +  ];
> +
> +  propagatedBuildInputs = [
> +    jsonschema
> +    pytest

> `pytest` should go to `buildInputs` to make overriding easy. See other pytest plugins.

This is not resolved yet.
