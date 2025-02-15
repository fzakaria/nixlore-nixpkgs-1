From: "yunz-dev" <yunz-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bunster: init at 0.8.0
Date: Sat, 15 Feb 2025 13:54:10 +0000
Message-ID: <382239.rc1957122270@nixpkgs.nixlore.dev>
In-Reply-To: <382239.rc1957107401@nixpkgs.nixlore.dev>
References: <382239@nixpkgs.nixlore.dev> <382239.rc1957107401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382239#discussion_r1957122270
X-GitHub-Login: yunz-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bunster/package.nix b/pkgs/by-name/bu/bunster/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildGoModule rec {
> +  pname = "bunster";
> +  version = "0.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "yassinebenaid";
> +    repo = "bunster";
> +    rev = "v${version}";

Thanks for looking over, will do!
