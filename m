From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decktape: init at 3.14.0
Date: Mon, 25 Nov 2024 23:41:35 +0000
Message-ID: <357118.rc1857477825@nixpkgs.nixlore.dev>
In-Reply-To: <357118.rc1855544399@nixpkgs.nixlore.dev>
References: <357118@nixpkgs.nixlore.dev> <357118.rc1855544399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357118#discussion_r1857477825
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decktape/package.nix b/pkgs/by-name/de/decktape/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +buildNpmPackage rec {
> +  name = "decktape";
> +  version = "3.14.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "astefanutti";
> +    repo = "decktape";
> +    rev = "v{version}";

It actually builds fine and works with that `rev` value, but good catch. Fixed.
