From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Sun, 23 Mar 2025 20:54:44 +0000
Message-ID: <355716.rc2009250434@nixpkgs.nixlore.dev>
In-Reply-To: <355716.patch.bf5eb535c367@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.patch.bf5eb535c367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r2009250434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/alist.nix b/nixos/tests/alist.nix
> @@ -0,0 +1,128 @@
> [...]
> +    openssl req \
> +      -x509 -newkey rsa:4096 -sha256 -days 365 \
> +      -nodes -out cert.pem -keyout key.pem \
> +      -subj '/CN=alist.test'
> +
> +    mkdir -p $out
> +    cp key.pem cert.pem $out
> +  '';

Use the snake oil certs, search for `./common/acme/server/snakeoil-certs.nix`  to find examples
