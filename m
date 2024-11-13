From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] archimede: init at 0.0.2
Date: Wed, 13 Nov 2024 14:56:44 +0000
Message-ID: <355257.rc1840498113@nixpkgs.nixlore.dev>
In-Reply-To: <355257.patch.aee73ac48858@nixpkgs.nixlore.dev>
References: <355257@nixpkgs.nixlore.dev> <355257.patch.aee73ac48858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355257#discussion_r1840498113
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archimede/package.nix b/pkgs/by-name/ar/archimede/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildGoModule {
> +  pname = "archimede";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "gennaro-tedesco";
> +    repo = "archimede";
> +    rev = "v${version}";

`"refs/tags/v${version}"` is safer if there is ever a branch name matching the tag name
