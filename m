From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg-livepeer: init at 7.0.1; livepeer: 0.5.20 -> 0.8.0
Date: Mon, 11 Nov 2024 00:57:33 +0000
Message-ID: <354396.rc1835840291@nixpkgs.nixlore.dev>
In-Reply-To: <354396.patch.a22d38826740@nixpkgs.nixlore.dev>
References: <354396@nixpkgs.nixlore.dev> <354396.patch.a22d38826740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354396#discussion_r1835840291
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livepeer/package.nix b/pkgs/by-name/li/livepeer/package.nix
> @@ -1,33 +1,49 @@
> [...]
> +
> +  meta = {
>      description = "Official Go implementation of the Livepeer protocol";
>      homepage = "https://livepeer.org";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ elitak ];
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ elitak ];

It'd be great if you could add yourself to the maintainers.
