From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.circus: build from source
Date: Tue, 29 Apr 2025 17:31:26 +0000
Message-ID: <402675.rc2067029813@nixpkgs.nixlore.dev>
In-Reply-To: <402675.rc2065621739@nixpkgs.nixlore.dev>
References: <402675@nixpkgs.nixlore.dev> <402675.rc2065621739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402675#discussion_r2067029813
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/circus/default.nix b/pkgs/development/python-modules/circus/default.nix
> @@ -17,11 +16,11 @@ buildPythonPackage rec {
> [...]
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-++alApmYrBI5sX6904JRrIsiYn0w5OxvaMsQIzkRsPQ=";
> +  src = fetchFromGitHub {
> +    owner = "circus-tent";
> +    repo = "circus";
> +    tag = "${version}";
> +    sha256 = "sha256-MiZXiGb6F8LAJLAdmEDBO8Y5cJxHJy7jMFi50Ac3Bsc=";

Done
