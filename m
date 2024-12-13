From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bashrun2: init at 0.2.6
Date: Fri, 13 Dec 2024 23:45:15 +0000
Message-ID: <364952.rc1884655853@nixpkgs.nixlore.dev>
In-Reply-To: <364952.patch.6118a3d758d1@nixpkgs.nixlore.dev>
References: <364952@nixpkgs.nixlore.dev> <364952.patch.6118a3d758d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364952#discussion_r1884655853
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bashrun2/package.nix b/pkgs/by-name/ba/bashrun2/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  pname = "bashrun2";
> +  version = "0.2.6-unstable-2024-12-09";
> +
> +  src = fetchFromGitHub {
> +    owner = "Dopplerian"; # Using my repo since I did a small fix for this to work in NixOS. If it gets merged, this can be changed to hbekel's original repo.
> +    repo = "bashrun2";
> +    rev = "e5beee70c0fdc3da0c581fb609466ff6201e15d3";
> +    sha256 = "KCm0v6rujJY2I2N3MbA6OVC1YuH6q9g2ntUBuya5uco=";

This should be `hash = "sha256-..."` now
