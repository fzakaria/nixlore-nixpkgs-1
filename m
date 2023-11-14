From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxext-opengraph: 0.8.2 -> 0.9.0
Date: Tue, 14 Nov 2023 15:52:57 +0000
Message-ID: <263973.rc1392823165@nixpkgs.nixlore.dev>
In-Reply-To: <263973.rc1375380637@nixpkgs.nixlore.dev>
References: <263973@nixpkgs.nixlore.dev> <263973.rc1375380637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263973#discussion_r1392823165
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxext-opengraph/default.nix b/pkgs/development/python-modules/sphinxext-opengraph/default.nix
> @@ -31,7 +31,7 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [
>      sphinx
> -    matplotlib
> +    matplotlib # Optional dependency

I did it in a different way.
Is that fine or are there any improvements that you can think of?
