From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixelflasher: init at 7.11.1.0
Date: Fri, 07 Mar 2025 00:04:37 +0000
Message-ID: <387750.rc1984210363@nixpkgs.nixlore.dev>
In-Reply-To: <387750.rc1984201290@nixpkgs.nixlore.dev>
References: <387750@nixpkgs.nixlore.dev> <387750.rc1984201290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387750#discussion_r1984210363
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  pname = "pixelflasher";
> +  version = "7.10.0.0";
> +  pyproject = false;
> +
> +  src = fetchFromGitHub {
> +    owner = "badabing2005";
> +    repo = "PixelFlasher";
> +    tag = "${version}";

it was supposed to be `"v${version}"`. my bad.
