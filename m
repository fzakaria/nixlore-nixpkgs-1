From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Thu, 06 Mar 2025 22:41:35 +0000
Message-ID: <378966.rc1984148321@nixpkgs.nixlore.dev>
In-Reply-To: <378966.rc1983554869@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.rc1983554869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1984148321
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-alertmanager.nix b/nixos/modules/services/matrix/matrix-alertmanager.nix
> @@ -0,0 +1,118 @@
> [...]
> +      description = "Makes the bot mention @room when posting an alert";
> +    };
> +    tokenFile = lib.mkOption {
> +      type = lib.types.path;
> +      description = "File that contains a valid Matrix token for the Matrix user.";
> +    };
> +    secretFile = lib.mkOption {
> +      type = lib.types.path;

Done, thanks!
