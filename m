From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pygments: 2.17.2 -> 2.18.0, add sigmanificient to maintainers
Date: Sat, 18 May 2024 10:36:33 +0000
Message-ID: <311223.rc1605750891@nixpkgs.nixlore.dev>
In-Reply-To: <311223.patch.c7153cc3501b@nixpkgs.nixlore.dev>
References: <311223@nixpkgs.nixlore.dev> <311223.patch.c7153cc3501b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311223#discussion_r1605750891
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygments/default.nix b/pkgs/development/python-modules/pygments/default.nix
> @@ -27,6 +28,7 @@ let pygments = buildPythonPackage
>  
>      # circular dependencies if enabled by default
>      doCheck = false;
> +    disabled = pythonOlder "3.8"; # 2.18.0 requirement

Please move this before `src`.
