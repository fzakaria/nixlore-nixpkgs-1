From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblapin: init at 0-unstable-2024-05-20
Date: Mon, 20 May 2024 10:14:01 +0000
Message-ID: <313069.rc1606554053@nixpkgs.nixlore.dev>
In-Reply-To: <313069.rc1606468662@nixpkgs.nixlore.dev>
References: <313069@nixpkgs.nixlore.dev> <313069.rc1606468662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313069#discussion_r1606554053
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liblapin/package.nix b/pkgs/by-name/li/liblapin/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  outputs = [ "out" "dev" ];
> +
> +  meta = {
> +    description = "Multimedia library for rookies and prototyping";
> +    homepage = "http://liblapin.org";
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ sigmanificient ];
> +  };

See the note about that
