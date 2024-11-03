From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Sun, 03 Nov 2024 18:30:34 +0000
Message-ID: <348025.rc1827039293@nixpkgs.nixlore.dev>
In-Reply-To: <348025.rc1826914319@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev> <348025.rc1826914319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1827039293
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/versionCheckHook.section.md b/doc/hooks/versionCheckHook.section.md
> @@ -16,20 +20,73 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
>    doInstallCheck = true;
>  
>    # ...
>  })
>  ```
>  
> -Note that for [`buildPythonPackage`](#buildpythonpackage-function) and [`buildPythonApplication`](#buildpythonapplication-function), `doInstallCheck` is enabled by default.

This info about an otherwise external actor (namely the Python ecosystem) was inserted among two text blocks that describe the main character of this text, namely the versioncheckhook.

Please look at the solution proposed for this.
