From: "naggie" <naggie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsnet: init at 0.8.1, nixos/dsnet: init
Date: Sun, 01 Jun 2025 21:40:36 +0000
Message-ID: <408421.rc2119621934@nixpkgs.nixlore.dev>
In-Reply-To: <408421.rc2119601136@nixpkgs.nixlore.dev>
References: <408421@nixpkgs.nixlore.dev> <408421.rc2119601136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408421#discussion_r2119621934
X-GitHub-Login: naggie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dsnet/package.nix b/pkgs/by-name/ds/dsnet/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +buildGoModule (finalAttrs: {
> +  pname = "dsnet";
> +  version = "0.8.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "naggie";
> +    repo = finalAttrs.pname;

Good point
