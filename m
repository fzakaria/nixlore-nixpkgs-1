From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Fri, 05 Jan 2024 17:47:59 +0000
Message-ID: <274052.rc1443175635@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1441220365@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1441220365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1443175635
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,250 @@
> [...]
> +          enable = mkEnableOption (lib.mdDoc ''
> +            If true, accessToken is ignored and the username/password below will be
> +            used instead. The access token of the bot will be stored in the dataPath.
> +          '');
> +
> +          username = mkOption {
> +            type = types.str;
> +            description = lib.mdDoc "The username to login with.";

Any reason this should be a multiline string?
