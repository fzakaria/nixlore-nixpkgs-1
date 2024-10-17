From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyflyby: init at 1.9.6
Date: Thu, 17 Oct 2024 07:57:32 +0000
Message-ID: <284453.rc1804292232@nixpkgs.nixlore.dev>
In-Reply-To: <284453.rc1804202655@nixpkgs.nixlore.dev>
References: <284453@nixpkgs.nixlore.dev> <284453.rc1804202655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284453#discussion_r1804292232
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyflyby/package.nix b/pkgs/by-name/py/pyflyby/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

i think fixed-point arguments is currently unsupported for `buildPython*`

https://github.com/NixOS/nixpkgs/pull/271387
