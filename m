From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Thu, 26 Oct 2023 08:04:21 +0000
Message-ID: <263048.rc1372754910@nixpkgs.nixlore.dev>
In-Reply-To: <263048.patch.29501a614d45@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.patch.29501a614d45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1372754910
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skrl/default.nix b/pkgs/development/python-modules/skrl/default.nix
> @@ -1,41 +1,30 @@
> [...]
> -
> +  pyproject = true;
>    disabled = pythonOlder "3.6";
>  
>    src = fetchFromGitHub {
>      owner = "Toni-SM";
>      repo = pname;
> -    rev = "refs/tags/${version}";

Please revert, the update script is putting it back anyway
