From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] algia: init at 0.0.74
Date: Sun, 07 Jul 2024 18:10:41 +0000
Message-ID: <324971.rc1667740318@nixpkgs.nixlore.dev>
In-Reply-To: <324971.rc1667700592@nixpkgs.nixlore.dev>
References: <324971@nixpkgs.nixlore.dev> <324971.rc1667700592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324971#discussion_r1667740318
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/algia/package.nix b/pkgs/by-name/al/algia/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  vendorHash = "sha256-fko9WC/Rh5fmoypqBuFKiuIuIJYMbKV+1uQKf5tFil0=";
> +
> +  meta = with lib; {
> +    description = "A cli application for nostr";
> +    homepage = "https://github.com/mattn/algia";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ haruki7049 ];
> +    platforms = [ "x86_64-linux" ];

yeah, `buildGoModule` already sets this 👍
