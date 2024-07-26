From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] algia: init at 0.0.74
Date: Fri, 26 Jul 2024 04:16:29 +0000
Message-ID: <324971.rc1692482748@nixpkgs.nixlore.dev>
In-Reply-To: <324971.rc1692414234@nixpkgs.nixlore.dev>
References: <324971@nixpkgs.nixlore.dev> <324971.rc1692414234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324971#discussion_r1692482748
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/algia/package.nix b/pkgs/by-name/al/algia/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  vendorHash = "sha256-fko9WC/Rh5fmoypqBuFKiuIuIJYMbKV+1uQKf5tFil0=";
> +
> +  meta = {
> +    description = "CLI application for nostr";
> +    homepage = "https://github.com/mattn/algia";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ haruki7049 ];

resolved: cff7937495d8a37a2436a6b0cf31cd2cf28849bd
