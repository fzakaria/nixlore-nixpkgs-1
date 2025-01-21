From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.manim: 0.18.1 -> 0.19.0
Date: Tue, 21 Jan 2025 21:49:03 +0000
Message-ID: <375320.rc1924406990@nixpkgs.nixlore.dev>
In-Reply-To: <375320.rc1924393471@nixpkgs.nixlore.dev>
References: <375320@nixpkgs.nixlore.dev> <375320.rc1924393471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375320#discussion_r1924406990
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manim/default.nix b/pkgs/development/python-modules/manim/default.nix
> @@ -257,25 +253,29 @@ buildPythonPackage rec {
>    nativeCheckInputs = [
>      ffmpeg
>      manim-tinytex
> +    pytest-cov-stub
>      pytest-xdist
>      pytestCheckHook
> +    versionCheckHook

For Python checkPhase is mapped to the installCheckPhase :man_shrugging: 

https://github.com/NixOS/nixpkgs/pull/324124
