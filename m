From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bt-migrate: init at 0-unstable-2023-08-17
Date: Mon, 25 Mar 2024 16:30:15 +0000
Message-ID: <293588.rc1537880732@nixpkgs.nixlore.dev>
In-Reply-To: <293588.rc1537701122@nixpkgs.nixlore.dev>
References: <293588@nixpkgs.nixlore.dev> <293588.rc1537701122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293588#discussion_r1537880732
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlite_orm/package.nix b/pkgs/by-name/sq/sqlite_orm/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Light header only SQLite ORM";
> +    homepage = "https://sqliteorm.com/";
> +    license = licenses.agpl3Only; # MIT license is commercial
> +    maintainers = with maintainers; [ ambroisie ];
> +  };

Completely zapped them, sorry.
