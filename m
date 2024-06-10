From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Mon, 10 Jun 2024 18:08:01 +0000
Message-ID: <274052.rc1633650379@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1632372715@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1632372715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1633650379
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,306 @@
> [...]
> +            description = ''
> +              If `true`, the bot will only autojoin rooms if the user is a manager.
> +            '';
> +          };
> +
> +          automaticallyRedactForReasons = lib.mkOption {
> +            type = lib.types.listOf lib.types.str;
> +            default = [ ];

Yeah, sounds even better than having to track upstream defaults :+1:
