From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.manim: 0.18.1 -> 0.19.0
Date: Tue, 21 Jan 2025 21:39:02 +0000
Message-ID: <375320.rc1924395906@nixpkgs.nixlore.dev>
In-Reply-To: <375320.rc1924393471@nixpkgs.nixlore.dev>
References: <375320@nixpkgs.nixlore.dev> <375320.rc1924393471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375320#discussion_r1924395906
X-GitHub-Login: GaetanLepage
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

Usually yes, but not for python packages (unless I'm wrong).
I was never able to get the `installCheckPhase` running on them. I don't remember well, but I think that there is a reason.
