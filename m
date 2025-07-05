From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python3-application: 3.0.6 -> 3.0.9, add NGI team
Date: Sat, 05 Jul 2025 03:55:31 +0000
Message-ID: <421509.rc2186507655@nixpkgs.nixlore.dev>
In-Reply-To: <421509.rc2186104374@nixpkgs.nixlore.dev>
References: <421509@nixpkgs.nixlore.dev> <421509.rc2186104374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421509#discussion_r2186507655
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-application/default.nix b/pkgs/development/python-modules/python3-application/default.nix
> @@ -28,6 +29,10 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "application" ];
>  
> +  passthru.updateScript = gitUpdater {
> +    rev-prefix = "release-";
> +  };
> +
>    meta = with lib; {

Sure!
