From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Sun, 03 Nov 2024 06:35:39 +0000
Message-ID: <348025.rc1826914319@nixpkgs.nixlore.dev>
In-Reply-To: <348025.patch.c2d89a15ae88@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev> <348025.patch.c2d89a15ae88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1826914319
X-GitHub-Login: doronbehar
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

What is your reasoning for putting this not right after the example? Here is my reasoning for putting it right after: I think, that most people when reading docs, look up for examples and read around them. Hence you increase the chances of this line to be read when you put it right after the example.
