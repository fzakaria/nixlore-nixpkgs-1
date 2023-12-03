From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixseparatedebuginfod: init at 0.3.0, plus module and nixos test
Date: Sun, 03 Dec 2023 21:43:13 +0000
Message-ID: <271030.rc1413212740@nixpkgs.nixlore.dev>
In-Reply-To: <271030.rc1409875396@nixpkgs.nixlore.dev>
References: <271030@nixpkgs.nixlore.dev> <271030.rc1409875396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271030#discussion_r1413212740
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixseparatedebuginfod/package.nix b/pkgs/by-name/ni/nixseparatedebuginfod/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "symphorien";
> +    repo = "nixseparatedebuginfod";
> +    rev = "v${version}";
> +    sha256 = "sha256-YclZV0n36KnkEZNcHxWqmuhdBa6eB8Wdmwcf5EMYEp4=";
> +  };
> +
> +  cargoSha256 = "sha256-bjgqG9/1dIYChs8Al+YHezJvud56WZYqZw8YUsODoRo=";

applied, thanks
