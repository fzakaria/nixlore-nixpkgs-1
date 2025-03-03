From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-heuristic-gc: init at 0.6.0
Date: Mon, 03 Mar 2025 23:18:21 +0000
Message-ID: <386861.rc1978374167@nixpkgs.nixlore.dev>
In-Reply-To: <386861.rc1978362669@nixpkgs.nixlore.dev>
References: <386861@nixpkgs.nixlore.dev> <386861.rc1978362669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386861#discussion_r1978374167
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-heuristic-gc/package.nix b/pkgs/by-name/ni/nix-heuristic-gc/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +}:
> +python3Packages.buildPythonPackage rec {
> +  pname = "nix-heuristic-gc";
> +  version = "0.6.0";
> +  src = fetchFromGitHub {
> +    owner = "risicle";
> +    repo = "nix-heuristic-gc";
> +    rev = version;

And now fixed with the "v" included too :)
