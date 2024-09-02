From: "HritwikSinghal" <HritwikSinghal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebrowser: 2.23.0 -> 2.31.0
Date: Mon, 02 Sep 2024 09:43:25 +0000
Message-ID: <326932.rc1740626031@nixpkgs.nixlore.dev>
In-Reply-To: <326932.rc1740622016@nixpkgs.nixlore.dev>
References: <326932@nixpkgs.nixlore.dev> <326932.rc1740622016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326932#discussion_r1740626031
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/filebrowser/default.nix b/pkgs/applications/networking/filebrowser/default.nix
> @@ -55,7 +56,8 @@ buildGoModule rec {
> [...]
>      homepage = "https://filebrowser.org";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [ nielsegberts ];
> +    maintainers = with maintainers; [ oakenshield ];
>      mainProgram = "filebrowser";
>    };
>  }
> +

fixed it :+1:
