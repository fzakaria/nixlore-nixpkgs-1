From: "stalkerhumanoid" <stalkerhumanoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mediafile: 0.10.1 -> 0.12.0
Date: Thu, 14 Mar 2024 11:25:49 +0000
Message-ID: <291184.rc1524680305@nixpkgs.nixlore.dev>
In-Reply-To: <291184.rc1513446596@nixpkgs.nixlore.dev>
References: <291184@nixpkgs.nixlore.dev> <291184.rc1513446596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291184#discussion_r1524680305
X-GitHub-Login: stalkerhumanoid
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

I don't think I can remove yet; I think they only removed it as a dependency in 0.13.0 (which doesn't seem to be released yet).
