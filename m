From: "bleetube" <bleetube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albyhub: init at 1.17.1
Date: Tue, 03 Jun 2025 14:33:44 +0000
Message-ID: <368929.rc2124051895@nixpkgs.nixlore.dev>
In-Reply-To: <368929.rc2122088005@nixpkgs.nixlore.dev>
References: <368929@nixpkgs.nixlore.dev> <368929.rc2122088005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929#discussion_r2124051895
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/albyhub/ldk-node/default.nix b/pkgs/by-name/al/albyhub/ldk-node/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    license = with lib.licenses; [
> +      asl20
> +      mit
> +    ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

@FliegendeWurst correctly pointed out that this won't build on darwin, so I ended up keeping this in
