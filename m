From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyclonedx-python: 3.11.7 -> 4.5.0
Date: Fri, 26 Jul 2024 19:52:45 +0000
Message-ID: <329874.rc1693519984@nixpkgs.nixlore.dev>
In-Reply-To: <329874.patch.d37488d44953@nixpkgs.nixlore.dev>
References: <329874@nixpkgs.nixlore.dev> <329874.patch.d37488d44953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329874#discussion_r1693519984
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cyclonedx-python-lib/default.nix b/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
> @@ -49,6 +49,7 @@ buildPythonPackage rec {
>      py-serializable
>      types-setuptools
>      types-toml
> +    jsonschema

We should start using `optional-dependencies`and follow the upstream requirements (https://github.com/CycloneDX/cyclonedx-python-lib/blob/main/pyproject.toml#L78-L81).
