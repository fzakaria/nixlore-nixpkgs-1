From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.download: init at 0.3.5
Date: Sun, 27 Apr 2025 17:30:41 +0000
Message-ID: <402140.rc2062683834@nixpkgs.nixlore.dev>
In-Reply-To: <402140.rc2062566013@nixpkgs.nixlore.dev>
References: <402140@nixpkgs.nixlore.dev> <402140.rc2062566013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402140#discussion_r2062683834
X-GitHub-Login: jolars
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

Done.
