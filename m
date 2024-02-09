From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pymicrobot: 0.0.10 -> 0.0.12
Date: Fri, 09 Feb 2024 10:17:17 +0000
Message-ID: <287426.rc1484122443@nixpkgs.nixlore.dev>
In-Reply-To: <287426.patch.bffdd5bcf58d@nixpkgs.nixlore.dev>
References: <287426@nixpkgs.nixlore.dev> <287426.patch.bffdd5bcf58d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287426#discussion_r1484122443
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymicrobot/default.nix b/pkgs/development/python-modules/pymicrobot/default.nix
> @@ -9,15 +9,15 @@
>  
>  buildPythonPackage rec {
>    pname = "pymicrobot";
> -  version = "0.0.10";
> +  version = "0.0.12";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

Where did you get the information from?
