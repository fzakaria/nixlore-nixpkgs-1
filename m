From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Wed, 12 Feb 2025 09:36:54 +0000
Message-ID: <378966.rc1952296390@nixpkgs.nixlore.dev>
In-Reply-To: <378966.rc1951858825@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.rc1951858825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1952296390
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/matrix-alertmanager.nix b/nixos/tests/matrix/matrix-alertmanager.nix
> @@ -0,0 +1,190 @@
> [...]
> +    '';
> +  in
> +  {
> +    name = "matrix-alertmanager";
> +    meta.maintainers = with pkgs.lib.maintainers; [ erethon ];
> +
> +    nodes = {
> +      homeserver =

Homeserver, often abbreviated HS, is what matrix calls the server part of the protocol. It's used this way in both Matrix nomenclature and throughout other nix packages/options https://spec.matrix.org/v1.13/#architecture
