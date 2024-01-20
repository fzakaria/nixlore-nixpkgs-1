From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttyd: add test & use systemd LoadCredential
Date: Sat, 20 Jan 2024 16:26:04 +0000
Message-ID: <281904.rc1460532380@nixpkgs.nixlore.dev>
In-Reply-To: <281904.rc1458185125@nixpkgs.nixlore.dev>
References: <281904@nixpkgs.nixlore.dev> <281904.rc1458185125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281904#discussion_r1460532380
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
> @@ -64,8 +64,7 @@ in
>          apply = value: if value == null then null else toString value;
>          description = lib.mdDoc ''
>            File containing the password to use for basic authentication.
> -          For insecurely putting the password in the globally readable store use
> -          `pkgs.writeText "ttydpw" "MyPassword"`.
> +          For setting the password use `pkgs.writeText "ttydpw" "MyPassword"`.

it totally is. Sorry not sure what I thought here.

Maybe we just keep the test and the rest gets removed?
