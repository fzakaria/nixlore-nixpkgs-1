From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.google-cloud-monitoring: 2.26.0 -> 2.27.0
Date: Fri, 14 Feb 2025 03:29:20 +0000
Message-ID: <381648.rc1955508003@nixpkgs.nixlore.dev>
In-Reply-To: <381648.patch.f7954dc3824a@nixpkgs.nixlore.dev>
References: <381648@nixpkgs.nixlore.dev> <381648.patch.f7954dc3824a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381648#discussion_r1955508003
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-monitoring/default.nix b/pkgs/development/python-modules/google-cloud-monitoring/default.nix
> @@ -16,15 +16,15 @@
> [...]
>    pname = "google-cloud-monitoring";
> -  version = "2.26.0";
> +  version = "2.27.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";
>  
>    src = fetchPypi {

I know I'm speaking to the void here but fetchFromGitHub is preferred
