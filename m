From: "Rookeur" <Rookeur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olvid: init at 1.5.0
Date: Wed, 06 Mar 2024 19:43:11 +0000
Message-ID: <293350.rc1515067496@nixpkgs.nixlore.dev>
In-Reply-To: <293350.rc1514996049@nixpkgs.nixlore.dev>
References: <293350@nixpkgs.nixlore.dev> <293350.rc1514996049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293350#discussion_r1515067496
X-GitHub-Login: Rookeur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olvid/package.nix b/pkgs/by-name/ol/olvid/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +  ];
> +in
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "olvid";
> +  version = "1.5.0";
> +
> +  repo = "olvid";

fixed
