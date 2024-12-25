From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.odds: init at 1.2
Date: Wed, 25 Dec 2024 23:00:14 +0000
Message-ID: <368180.rc1897498236@nixpkgs.nixlore.dev>
In-Reply-To: <368180.patch.be157625b60a@nixpkgs.nixlore.dev>
References: <368180@nixpkgs.nixlore.dev> <368180.patch.be157625b60a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368180#discussion_r1897498236
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/odds/default.nix b/pkgs/development/ocaml-modules/odds/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  duneVersion = "3";
> +
> +  minimalOcamlVersion = "5.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "raphael-proust";
> +    repo = pname;
> +    rev = version;

`tag = `
