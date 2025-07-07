From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.redis(-lwt): init at 0.5
Date: Mon, 07 Jul 2025 18:48:39 +0000
Message-ID: <423287.rc2190813246@nixpkgs.nixlore.dev>
In-Reply-To: <423287.patch.e8687dc75039@nixpkgs.nixlore.dev>
References: <423287@nixpkgs.nixlore.dev> <423287.patch.e8687dc75039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423287#discussion_r2190813246
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/redis/default.nix b/pkgs/development/ocaml-modules/redis/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  minimalOCamlVersion = "4.03";
> +
> +  src = fetchurl {
> +    url = "https://github.com/0xffea/ocaml-redis/releases/download/v${version}/redis-${version}.tbz";
> +    hash = "sha256-Cli30Elur3tL/0bWK6PBBy229TK4jsQnN/0oVQux01I=";
> +  };
> +
> +  buildInputs = [ ];

Remove?
