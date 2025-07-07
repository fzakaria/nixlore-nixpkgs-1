From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.redis(-lwt): init at 0.5
Date: Mon, 07 Jul 2025 18:53:09 +0000
Message-ID: <423287.rc2190820279@nixpkgs.nixlore.dev>
In-Reply-To: <423287.rc2190812388@nixpkgs.nixlore.dev>
References: <423287@nixpkgs.nixlore.dev> <423287.rc2190812388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423287#discussion_r2190820279
X-GitHub-Login: marijanp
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

lwt -> Lwt
