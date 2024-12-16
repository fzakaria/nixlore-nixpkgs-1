From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opener: init at 0.1.5
Date: Mon, 16 Dec 2024 07:56:38 +0000
Message-ID: <364141.rc1886332092@nixpkgs.nixlore.dev>
In-Reply-To: <364141.rc1886036753@nixpkgs.nixlore.dev>
References: <364141@nixpkgs.nixlore.dev> <364141.rc1886036753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364141#discussion_r1886332092
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opener/package.nix b/pkgs/by-name/op/opener/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildGoModule rec {
> +  pname = "opener";
> +  version = "0.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "superbrothers";
> +    repo = "opener";
> +    rev = "refs/tags/v${version}";

I was taught that you should mostly use it in large files rather than small ones.
