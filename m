From: "EricTheMagician" <EricTheMagician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Fri, 22 Mar 2024 18:53:03 +0000
Message-ID: <296461.rc1536053934@nixpkgs.nixlore.dev>
In-Reply-To: <296461.rc1527380174@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.rc1527380174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1536053934
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libmambapy/default.nix b/pkgs/development/python-modules/libmambapy/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +, ...
> +}:
> +buildPythonPackage rec {
> +  pname = "libmambapy";
> +  version = "1.5.7";
> +  pyproject = true;
> +  nativeBuildInputs = [ cmake ninja breakpointHook ];
> +  buildInputs = [ python libmamba pybind11 ];

@SomeoneSerge  I'm not sure what to make of your last comment. Is it fine as is or do I need to move it `nativeBuildInputs` and troubleshoot the error?
