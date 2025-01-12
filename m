From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] weblate: 5.8.3 -> 5.9.2 and fix
Date: Sun, 12 Jan 2025 05:20:34 +0000
Message-ID: <369307.rc1912370162@nixpkgs.nixlore.dev>
In-Reply-To: <369307.rc1899571583@nixpkgs.nixlore.dev>
References: <369307@nixpkgs.nixlore.dev> <369307.rc1899571583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369307#discussion_r1912370162
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crochet/default.nix b/pkgs/development/python-modules/crochet/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  dependencies = [
> +    twisted
> +    wrapt
> +  ];
> +
> +  pythonImportsCheck = [ "crochet" ];
> +

Good catch,  thank you.
