From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] algia: init at 0.0.74
Date: Mon, 08 Jul 2024 00:49:05 +0000
Message-ID: <324971.rc1667822368@nixpkgs.nixlore.dev>
In-Reply-To: <324971.rc1667700622@nixpkgs.nixlore.dev>
References: <324971@nixpkgs.nixlore.dev> <324971.rc1667700622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324971#discussion_r1667822368
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/algia/package.nix b/pkgs/by-name/al/algia/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-t6XDw40FTa7QkZmOkgAufWV1aFjQrLWmycp+zcVYQWs=";
> +  };
> +
> +  vendorHash = "sha256-fko9WC/Rh5fmoypqBuFKiuIuIJYMbKV+1uQKf5tFil0=";
> +
> +  meta = with lib; {
> +    description = "A cli application for nostr";

I wrote the description quoted by: https://github.com/mattn/algia#:~:text=About-,A%20cli%20application%20for%20nostr,-Topics

Should I rewrite the description to suggested one by you?
