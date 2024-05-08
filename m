From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral-language-server: init at 1.0.8
Date: Wed, 08 May 2024 10:40:23 +0000
Message-ID: <301730.rc1593822126@nixpkgs.nixlore.dev>
In-Reply-To: <301730.rc1593718582@nixpkgs.nixlore.dev>
References: <301730@nixpkgs.nixlore.dev> <301730.rc1593718582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301730#discussion_r1593822126
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spectral-language-server/package.nix b/pkgs/by-name/sp/spectral-language-server/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +    src = fetchFromGitHub {
> +      owner = "stoplightio";
> +      repo = "vscode-spectral";
> +      rev = "v${version}";
> +      hash = "sha256-TWy+bC6qhTKDY874ORTBbvCIH8ycpmBiU8GLYxBIiAs=";
> +    };
> +

I could not find any causes for ofborg throwing errors, so this was helpful. I have added the package.json in vscode-spectral to nixpkgs.
Sorry to bother you, I'd like to confirm my understanding. Does `mkYarnPackage` need package.json because it tries to fetch dependencies with IFD before downloading from GitHub?
