From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.runstats: init at 2.0.0
Date: Mon, 06 Jan 2025 12:20:31 +0000
Message-ID: <371277.rc1904086189@nixpkgs.nixlore.dev>
In-Reply-To: <371277.rc1903444698@nixpkgs.nixlore.dev>
References: <371277@nixpkgs.nixlore.dev> <371277.rc1903444698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371277#discussion_r1904086189
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/runstats/default.nix b/pkgs/development/python-modules/runstats/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  build-system = [
> +    setuptools
> +    cython
> +  ];
> +
> +  pythonImportsCheck = [ "runstats" ];
> +
> +  meta = with lib; {

I thought this was the preferred way to add meta field looking through all the other python packages. But i changed it
