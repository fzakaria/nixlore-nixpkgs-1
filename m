From: "ChocolateLoverRaj" <ChocolateLoverRaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cros-ectool: init
Date: Mon, 13 May 2024 01:29:16 +0000
Message-ID: <310276.rc1597778832@nixpkgs.nixlore.dev>
In-Reply-To: <310276.rc1597731803@nixpkgs.nixlore.dev>
References: <310276@nixpkgs.nixlore.dev> <310276.rc1597731803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310276#discussion_r1597778832
X-GitHub-Login: ChocolateLoverRaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cros-ectool/package.nix b/pkgs/by-name/cr/cros-ectool/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  nativeBuildInputs = with pkgs; [ cmake ninja pkg-config libusb libftdi1 ];
> +  src = pkgs.fetchFromGitLab {
> +    domain = "gitlab.howett.net";
> +    owner = "DHowett";
> +    repo = "ectool";
> +    rev = "39d64fb0e79e874cfe9877af69158fc2520b1a80";
> +    hash = "sha256-SHRnyqicFlviBDu3aH+uKVUstVxpIhZV6JSuZOgOwXU=";
> +  };

Maybe. Idk what commands are being run in Terra though.
