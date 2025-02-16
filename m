From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Sun, 16 Feb 2025 17:55:30 +0000
Message-ID: <378966.rc1957380186@nixpkgs.nixlore.dev>
In-Reply-To: <378966.rc1957362095@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.rc1957362095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1957380186
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-alertmanager.nix b/nixos/modules/services/matrix/matrix-alertmanager.nix
> @@ -0,0 +1,92 @@
> [...]
> +      type = lib.types.str;
> +      description = "Matrix user to use for the bot.";
> +      example = "@alertmanageruser:example.com";
> +    };
> +    matrixRooms = lib.mkOption {
> +      type = lib.types.listOf lib.types.str;
> +      description = ''
> +        Combination of Alertmanager receiver(s) and rooms for the bot to join.

Makes sense, I didn't realize we make modules be so "constrained", but that's good I guess. Thank you for the suggestion, changes applied.
