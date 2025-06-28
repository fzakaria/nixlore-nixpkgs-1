From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/corteza: init, nixosTests.corteza: init
Date: Sat, 28 Jun 2025 10:39:05 +0000
Message-ID: <420428.rc2173200712@nixpkgs.nixlore.dev>
In-Reply-To: <420428.rc2171419918@nixpkgs.nixlore.dev>
References: <420428@nixpkgs.nixlore.dev> <420428.rc2171419918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420428#discussion_r2173200712
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/corteza.nix b/nixos/tests/corteza.nix
> @@ -0,0 +1,49 @@
> [...]
> +      };
> +
> +      systemd.services.corteza = {
> +        requires = [ "postgresql.service" ];
> +        after = [ "postgresql.service" ];
> +      };
> +
> +      services.postgresql = {

While there are some instances, it doesn't seem like a common practice in Nixpkgs.
