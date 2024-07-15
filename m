From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mackup: remove nose dependency and modernize
Date: Mon, 15 Jul 2024 09:40:16 +0000
Message-ID: <327240.rc1677562092@nixpkgs.nixlore.dev>
In-Reply-To: <327240.patch.f68963c3648c@nixpkgs.nixlore.dev>
References: <327240@nixpkgs.nixlore.dev> <327240.patch.f68963c3648c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327240#discussion_r1677562092
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mackup/package.nix b/pkgs/by-name/ma/mackup/package.nix
> @@ -21,21 +21,20 @@ python3Packages.buildPythonApplication rec {
> [...]
> +  build-system = with python3Packages; [
>      poetry-core
> -    nose
>    ];
>  
> -  propagatedBuildInputs = with python3Packages; [
> +  dependencies = with python3Packages; [
>      six

The `six` dependency was also removed upstream.
