From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mediafile: 0.10.1 -> 0.12.0
Date: Fri, 15 Mar 2024 12:17:47 +0000
Message-ID: <291184.rc1526207316@nixpkgs.nixlore.dev>
In-Reply-To: <291184.rc1513446596@nixpkgs.nixlore.dev>
References: <291184@nixpkgs.nixlore.dev> <291184.rc1513446596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291184#discussion_r1526207316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mediafile/default.nix b/pkgs/development/python-modules/mediafile/default.nix
> @@ -19,7 +19,7 @@ buildPythonPackage rec {
>      owner = "beetbox";
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-2h17FA0GTY4R+WhZiQtPFYf6gH7XLbI3aOB/nUXFtJI=";
> +    hash = "sha256-5HHfG1hCIbM/QSXgB61yHNNWJTsuyAh6CQJ7SZhZuvo=";
>    };
>  
>    nativeBuildInputs = [

Ups, yeah true https://github.com/beetbox/mediafile/commit/f2db5237e435e788fc810353df8756e23e38ddd6
