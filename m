From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pls: 5.4.0 -> 0.0.1-beta.2
Date: Mon, 04 Dec 2023 06:37:36 +0000
Message-ID: <271952.rc1413425332@nixpkgs.nixlore.dev>
In-Reply-To: <271952.rc1413294728@nixpkgs.nixlore.dev>
References: <271952@nixpkgs.nixlore.dev> <271952.rc1413294728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271952#discussion_r1413425332
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/pls/package.nix b/pkgs/by-name/pl/pls/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    };
> +  };
> +
> +  meta = {
> +    description = "Prettier and powerful ls";
> +    homepage = "https://pls-rs.github.io/pls/";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ arjan-s tomasajt ];

Thanks
