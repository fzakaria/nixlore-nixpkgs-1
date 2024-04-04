From: "lachrymaLF" <lachrymaLF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrapaper: init at 3.3.2
Date: Thu, 04 Apr 2024 04:36:44 +0000
Message-ID: <300104.rc1550911007@nixpkgs.nixlore.dev>
In-Reply-To: <300104.rc1548998686@nixpkgs.nixlore.dev>
References: <300104@nixpkgs.nixlore.dev> <300104.rc1548998686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300104#discussion_r1550911007
X-GitHub-Login: lachrymaLF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydrapaper/package.nix b/pkgs/by-name/hy/hydrapaper/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "hydrapaper";
> +  version = "3.3.2";
> +
> +  src = fetchFromGitLab {
> +    owner = "gabmus";
> +    repo = "HydraPaper";
> +    rev = "4589088da390362906ac9fecb8d4b26f594656d9";

I didn't know about that, thanks!
