From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spotify-cli: init at 0.3.12
Date: Sun, 28 Jan 2024 19:37:44 +0000
Message-ID: <284327.rc1468925388@nixpkgs.nixlore.dev>
In-Reply-To: <284327.patch.a77b1604d9a8@nixpkgs.nixlore.dev>
References: <284327@nixpkgs.nixlore.dev> <284327.patch.a77b1604d9a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284327#discussion_r1468925388
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotify-cli/package.nix b/pkgs/by-name/sp/spotify-cli/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "spotify-cli";
> +  version = "0.3.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "ledesmablt";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-25eMM63a/axgDXCXah+zxwgXyrFHEciGE97ya49r43c=";

Nit: I've seen some reviewers have a strong preference for naming this attribute as `hash` instead of `sha256`, but I'm not familiar enough to know the reasons why.
