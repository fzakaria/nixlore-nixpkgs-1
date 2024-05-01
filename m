From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-wide: Replace unsupported dontCheck with doCheck attribute
Date: Wed, 01 May 2024 11:32:11 +0000
Message-ID: <307838.rc1586208336@nixpkgs.nixlore.dev>
In-Reply-To: <307838.rc1586133452@nixpkgs.nixlore.dev>
References: <307838@nixpkgs.nixlore.dev> <307838.rc1586133452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307838#discussion_r1586208336
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpt-2-simple/default.nix b/pkgs/development/python-modules/gpt-2-simple/default.nix
> @@ -15,7 +15,7 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ regex requests tqdm numpy toposort tensorflow ];
>  
> -  dontCheck = true; # no tests in upstream
> +  doCheck = false; # no tests in upstream;

Great feedback, @TomaSajt, I'll look into in the coming days. 👍
