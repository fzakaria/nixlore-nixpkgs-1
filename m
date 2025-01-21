From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.manim: 0.18.1 -> 0.19.0
Date: Tue, 21 Jan 2025 21:40:57 +0000
Message-ID: <375320.rc1924397908@nixpkgs.nixlore.dev>
In-Reply-To: <375320.rc1924393471@nixpkgs.nixlore.dev>
References: <375320@nixpkgs.nixlore.dev> <375320.rc1924393471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375320#discussion_r1924397908
X-GitHub-Login: NickCao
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

Let's ask @mweinelt
