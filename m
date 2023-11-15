From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Wed, 15 Nov 2023 22:48:04 +0000
Message-ID: <267461.rc1394947413@nixpkgs.nixlore.dev>
In-Reply-To: <267461@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1394947413
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/marcel/default.nix b/pkgs/shells/marcel/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +, fetchFromGitHub
> +, setuptools
> +, dill
> +, psutil
> +, makeWrapper
> +, python3
> +, bash
> +}:

```suggestion
{ lib
, buildPythonPackage
, fetchFromGitHub
, dill
, psutil
, python3
, bash
}:
```
There are some unused imports.
(`makeWrapper` is provided by `buildPythonPackage`)
