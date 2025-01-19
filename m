From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crusader: init at 0.3.2
Date: Sun, 19 Jan 2025 08:54:35 +0000
Message-ID: <374879.rc1921503876@nixpkgs.nixlore.dev>
In-Reply-To: <374879.rc1921297374@nixpkgs.nixlore.dev>
References: <374879@nixpkgs.nixlore.dev> <374879.rc1921297374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374879#discussion_r1921503876
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crusader/package.nix b/pkgs/by-name/cr/crusader/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "crusader";
> +  version = "0.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "Zoxc";
> +    repo = "crusader";
> +    rev = "v${version}";

Thanks, I always seem to forgot this.
