From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.decoders: init at 1.0.0 with dependencies
Date: Thu, 22 May 2025 21:19:34 +0000
Message-ID: <409636.rc2103414556@nixpkgs.nixlore.dev>
In-Reply-To: <409636.rc2103291554@nixpkgs.nixlore.dev>
References: <409636@nixpkgs.nixlore.dev> <409636.rc2103291554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409636#discussion_r2103414556
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bencode/default.nix b/pkgs/development/ocaml-modules/bencode/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    url = "https://github.com/rgrinberg/bencode/archive/${version}.tar.gz";
> +    hash = "sha256-Iz6uCBcSbpxKeBvxMp2DRnK3eVTmuYOk0KKY0eL/B1Y=";
> +  };
> +
> +  checkInputs = [
> +    ounit
> +    qcheck
> +  ];

Good catch, added
