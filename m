From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sat, 27 Jan 2024 22:10:24 +0000
Message-ID: <274052.rc1468667750@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1441186079@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1441186079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1468667750
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,250 @@
> [...]
> +
> +    users = {
> +      users.draupnir = {
> +        group = "draupnir";
> +        isSystemUser = true;
> +      };
> +      groups.draupnir = { };
> +    };

Enable `DynamicUser=`
