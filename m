From: "juliusrickert" <juliusrickert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudprober: init at 0.14.0
Date: Sun, 18 May 2025 23:00:17 +0000
Message-ID: <406437.rc2094648724@nixpkgs.nixlore.dev>
In-Reply-To: <406437.rc2085017056@nixpkgs.nixlore.dev>
References: <406437@nixpkgs.nixlore.dev> <406437.rc2085017056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406437#discussion_r2094648724
X-GitHub-Login: juliusrickert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudprober/package.nix b/pkgs/by-name/cl/cloudprober/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "cloudprober";
> +  version = "0.14.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "cloudprober";
> +    repo = "cloudprober";
> +    rev = "v${version}";
> +    sha256 = "sha256-t32mALyxtapPSzf/pNG0MGS2jjq0Dwm31qQZAlZI5zE=";

Incorporated in f639f1627eea9505705bc80219d23ed0c0a92148, squashed into 41205b9a1c8688f00441b7fc1c1345e48929d040.
