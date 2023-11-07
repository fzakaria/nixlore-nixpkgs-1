From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Tue, 07 Nov 2023 20:07:43 +0000
Message-ID: <266099.rc1385496491@nixpkgs.nixlore.dev>
In-Reply-To: <266099.rc1385447572@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev> <266099.rc1385447572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1385496491
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glfw/default.nix b/pkgs/development/python-modules/glfw/default.nix
> @@ -12,35 +7,29 @@ buildPythonPackage rec {
> [...]
>    disabled = pythonOlder "3.7";
>  
> -  src = fetchFromGitHub {
> -    owner = "FlorianRhiem";
> -    repo = "pyGLFW";
> -    rev = "refs/tags/v${version}";
> -    hash = "sha256-3K+mDSz4ifVYkUvhd2XDPbhh6UCY4y54YqNLoAYDsP0=";
> +  src = fetchPypi {

I was under the impression it was the other way around. Reverted.
