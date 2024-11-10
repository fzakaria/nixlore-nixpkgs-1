From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hullcaster: init at 0.1.2
Date: Sun, 10 Nov 2024 08:29:09 +0000
Message-ID: <354765.rc1835621233@nixpkgs.nixlore.dev>
In-Reply-To: <354765.rc1835555294@nixpkgs.nixlore.dev>
References: <354765@nixpkgs.nixlore.dev> <354765.rc1835555294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354765#discussion_r1835621233
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hullcaster/package.nix b/pkgs/by-name/hu/hullcaster/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "hullcaster";
> +  version = "v0.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "gilcu3";
> +    repo = pname;

thanks, pushed an update
