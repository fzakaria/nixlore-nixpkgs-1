From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add the -lts and -sts aliases to dotnet
Date: Tue, 17 Oct 2023 19:17:56 +0000
Message-ID: <261695.rc1362643349@nixpkgs.nixlore.dev>
In-Reply-To: <261695.patch.5ce3615e6737@nixpkgs.nixlore.dev>
References: <261695@nixpkgs.nixlore.dev> <261695.patch.5ce3615e6737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261695#discussion_r1362643349
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonnet/default.nix b/pkgs/development/python-modules/pythonnet/default.nix
> @@ -38,7 +38,7 @@ buildPythonPackage {
>  
>    nativeBuildInputs = [
>      setuptools
> -    dotnet-sdk

You can make an improvement here - `dotnetCorePackages.sdk_6_0` should be used here
