From: "DOD-101" <DOD-101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] config-store: init at 1.0.0
Date: Tue, 10 Dec 2024 05:53:25 +0000
Message-ID: <363701.rc1877380546@nixpkgs.nixlore.dev>
In-Reply-To: <363701.rc1876912923@nixpkgs.nixlore.dev>
References: <363701@nixpkgs.nixlore.dev> <363701.rc1876912923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363701#discussion_r1877380546
X-GitHub-Login: DOD-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/config-store/package.nix b/pkgs/by-name/co/config-store/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pname = "config-store";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "DOD-101";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-dmFIB9tVI5/hnI+VKeawFzKi6UJrRis0tpeQE5a5dGU=";

Interesting. I didn't know that. Thx
