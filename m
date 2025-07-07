From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.redis(-lwt): init at 0.5
Date: Mon, 07 Jul 2025 18:47:58 +0000
Message-ID: <423287.rc2190812388@nixpkgs.nixlore.dev>
In-Reply-To: <423287.patch.9a88eb0da981@nixpkgs.nixlore.dev>
References: <423287@nixpkgs.nixlore.dev> <423287.patch.9a88eb0da981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423287#discussion_r2190812388
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/redis/lwt.nix b/pkgs/development/ocaml-modules/redis/lwt.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    redis
> +    lwt
> +  ];
> +
> +  meta = redis.meta // {
> +    description = "Redis client (lwt interface)";

Nit: official docs use “Lwt”
