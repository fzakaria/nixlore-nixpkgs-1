From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuradio3_8: fix build
Date: Fri, 18 Oct 2024 09:11:48 +0000
Message-ID: <348477.rc1806164456@nixpkgs.nixlore.dev>
In-Reply-To: <348477.patch.26fe643ad8df@nixpkgs.nixlore.dev>
References: <348477@nixpkgs.nixlore.dev> <348477.patch.26fe643ad8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348477#discussion_r1806164456
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/3.8.nix b/pkgs/applications/radio/gnuradio/3.8.nix
> @@ -83,7 +95,7 @@ let
>      python-support = {
>        pythonRuntime = [ python.pkgs.six ];
>        native = [
> -        swig
> +        swig3

This also requires changing the `swig` that is passed to the `gnuradio3_8Packages`...
