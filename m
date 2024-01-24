From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gow: init at unstable-2023-10-26
Date: Wed, 24 Jan 2024 18:15:36 +0000
Message-ID: <283553.rc1465364997@nixpkgs.nixlore.dev>
In-Reply-To: <283553.patch.e9318a03a805@nixpkgs.nixlore.dev>
References: <283553@nixpkgs.nixlore.dev> <283553.patch.e9318a03a805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283553#discussion_r1465364997
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gow/package.nix b/pkgs/by-name/go/gow/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  pname = "gow";
> +  version = "unstable-2023-08-26";
> +  rev = "af11a6e1e9ebccdcdace2a6df619355b85494d74";
> +
> +  src = fetchFromGitHub {
> +    owner = "mitranim";
> +    repo = pname;
> +    inherit rev;

Keeping the rev outside is redundant. If you need it elsewhere in the derivation, you can use it as `src.rev`
