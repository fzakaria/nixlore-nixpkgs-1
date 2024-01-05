From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Fri, 05 Jan 2024 17:44:53 +0000
Message-ID: <274052.rc1443172385@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1441185512@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1441185512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1443172385
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,250 @@
> [...]
> +        ProtectHome = true;
> +        PrivateTmp = true;
> +        NoNewPrivileges = true;
> +        PrivateDevices = true;
> +        User = "draupnir";
> +        Restart = "on-failure";
> +
> +        /* TODO: wait for #102397 to be resolved. Then load secrets from $CREDENTIALS_DIRECTORY+"/NAME"

I have no idea how I'd go about implementing it, hence I left it as is.
Guidance would be appreciated.
