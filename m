From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opener: init at 0.1.5
Date: Mon, 16 Dec 2024 13:01:02 +0000
Message-ID: <364141.rc1886781944@nixpkgs.nixlore.dev>
In-Reply-To: <364141.rc1886036753@nixpkgs.nixlore.dev>
References: <364141@nixpkgs.nixlore.dev> <364141.rc1886036753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364141#discussion_r1886781944
X-GitHub-Login: zimward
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

it's mostly a personal preference, in large files it's more important to make it clear where the value originates from and there is no consensus about it. IIRC there is also a small eval penalty for `rec` but that shouldn't really be a concern here.

That is why i stated it's a personal nit that you can ignore if you disagree.
