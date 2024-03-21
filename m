From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jnv: init at 0.1.2
Date: Thu, 21 Mar 2024 12:14:09 +0000
Message-ID: <297476.rc1533786624@nixpkgs.nixlore.dev>
In-Reply-To: <297476.patch.623abc9470a2@nixpkgs.nixlore.dev>
References: <297476@nixpkgs.nixlore.dev> <297476.patch.623abc9470a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297476#discussion_r1533786624
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jn/jnv/package.nix b/pkgs/by-name/jn/jnv/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Interactive JSON filter using jq";
> +    mainProgram = "jnv";
> +    homepage = "https://github.com/ynqa/jnv";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ nealfennimore ];
> +    platforms = platforms.unix;

Usually we don't set this field since it is auto-set from buildRustPackage.
