From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.download: init at 0.3.5
Date: Sun, 27 Apr 2025 08:46:46 +0000
Message-ID: <402140.rc2062566013@nixpkgs.nixlore.dev>
In-Reply-To: <402140.patch.097457111f7c@nixpkgs.nixlore.dev>
References: <402140@nixpkgs.nixlore.dev> <402140.patch.097457111f7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402140#discussion_r2062566013
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/download/default.nix b/pkgs/development/python-modules/download/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "download"
> +  ];
> +
> +  meta = {
> +    description = "A quick module to help downloading files using python";
> +    homepage = "https://pypi.org/project/download/";

Homepage should be GitHub repo
