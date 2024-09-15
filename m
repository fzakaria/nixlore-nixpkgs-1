From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winbox4: init at 4.0beta9
Date: Sun, 15 Sep 2024 09:26:48 +0000
Message-ID: <338351.rc1760005264@nixpkgs.nixlore.dev>
In-Reply-To: <338351.rc1759685469@nixpkgs.nixlore.dev>
References: <338351@nixpkgs.nixlore.dev> <338351.rc1759685469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338351#discussion_r1760005264
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winbox4/package.nix b/pkgs/by-name/wi/winbox4/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    })
> +  ];
> +
> +  migrationScript = writeShellApplication {
> +    name = "winbox-migrate";
> +    text = ''
> +      XDG_DATA_HOME=''${XDG_DATA_HOME:-$HOME/.local/share}
> +      sourceFile="$HOME/.wine/drive_c/users/$USER/Application Data/Mikrotik/Winbox/Addresses.cdb"

Yup, looks to be working for me now
