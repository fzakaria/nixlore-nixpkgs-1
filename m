From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-lc: init at 1.37.0
Date: Sat, 10 Aug 2024 05:23:50 +0000
Message-ID: <333578.rc1712553876@nixpkgs.nixlore.dev>
In-Reply-To: <333578.patch.2108cafdf5b6@nixpkgs.nixlore.dev>
References: <333578@nixpkgs.nixlore.dev> <333578.patch.2108cafdf5b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333578#discussion_r1712553876
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +buildGoModule rec {
> +  pname = "aws-lc";
> +  version = "1.33.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "aws";
> +    repo = "aws-lc";
> +    rev = "v${version}";

Can reference `finalAttrs.version`
