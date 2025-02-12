From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Wed, 12 Feb 2025 10:04:58 +0000
Message-ID: <378966.rc1952342872@nixpkgs.nixlore.dev>
In-Reply-To: <378966.rc1951858825@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.rc1951858825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1952342872
X-GitHub-Login: jfly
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

Ah, nevermind, then!
