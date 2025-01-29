From: "dzmitry-lahoda" <dzmitry-lahoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsh: init at 1.3.3
Date: Wed, 29 Jan 2025 12:15:46 +0000
Message-ID: <372168.rc1933775227@nixpkgs.nixlore.dev>
In-Reply-To: <372168.rc1932843604@nixpkgs.nixlore.dev>
References: <372168@nixpkgs.nixlore.dev> <372168.rc1932843604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372168#discussion_r1933775227
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsh/package.nix b/pkgs/by-name/ls/lsh/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +  vendorHash = "sha256-ogdyzfayleka4Y8x74ZtttD7MaeCl1qP/rQi9x0tMto=";
> +  subPackages = [ "." ];
> +  meta = with lib; {
> +    description = "Command-Line Interface for Latitude.sh";
> +    homepage = "https://github.com/latitudesh/lsh";
> +    license = licenses.mit;
> +    changelog = "https://github.com/latitudesh/lsh/releases/tag/v${version}";

Gap when there is no tool under such name in stable at least half year.
