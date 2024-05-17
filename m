From: "youhaveme9" <youhaveme9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.devgoldyutils, python312Packages.devgoldyutils: init at 3.0.0
Date: Fri, 17 May 2024 17:45:08 +0000
Message-ID: <312461.rc1605366652@nixpkgs.nixlore.dev>
In-Reply-To: <312461.rc1605161318@nixpkgs.nixlore.dev>
References: <312461@nixpkgs.nixlore.dev> <312461.rc1605161318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312461#discussion_r1605366652
X-GitHub-Login: youhaveme9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devgoldyutils/default.nix b/pkgs/development/python-modules/devgoldyutils/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pythonImportsCheck = [ "devgoldyutils" ];
> +
> +  meta = with lib; {
> +    description = "A collection of utility functions for Python used by mov-cli";
> +    homepage = "https://github.com/THEGOLDENPRO/devgoldyutils";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ roshaen ];
> +  };

I'm little confused here
I observed this pattern is used in every other python-module
Can you please tell me what am I missing here?
