From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Tue, 23 Jul 2024 10:29:51 +0000
Message-ID: <274052.rc1687823178@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1685772346@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1685772346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1687823178
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.md b/nixos/modules/services/matrix/draupnir.md
> @@ -0,0 +1,80 @@
> [...]
> +    settings = {
> +      managementRoom = "!yyy:domain.tld";
> +      protectedRooms = [
> +        "https://matrix.to/#/!xxx:domain.tld"
> +      ];
> +    };
> +  };
> +}

Extract, format, reinsert.
