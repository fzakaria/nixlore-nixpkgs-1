From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.succulent: 0.3.4 -> 0.4.0
Date: Fri, 27 Sep 2024 20:40:18 +0000
Message-ID: <344876.rc1779132657@nixpkgs.nixlore.dev>
In-Reply-To: <344876.patch.d0b0167ae8cf@nixpkgs.nixlore.dev>
References: <344876@nixpkgs.nixlore.dev> <344876.patch.d0b0167ae8cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344876#discussion_r1779132657
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/succulent/default.nix b/pkgs/development/python-modules/succulent/default.nix
> @@ -35,9 +39,9 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [
>      flask
>      lxml
> +    numpy
>      pandas
>      pyyaml
> -    xmltodict

This should be removed from the arguments above as well
