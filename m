From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Mon, 15 Jan 2024 21:39:13 +0000
Message-ID: <264087.rc1452757995@nixpkgs.nixlore.dev>
In-Reply-To: <264087.rc1375408586@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.rc1375408586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1452757995
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/matter-server.nix b/nixos/modules/services/home-automation/matter-server.nix
> @@ -0,0 +1,123 @@
> [...]
> +    systemd.services.matter-server = {
> +      after = [
> +        "network-online.target"
> +        "avahi-daemon.target"
> +      ];
> +      wantedBy = [
> +        "multi-user.target"
> +        "home-assistant.target"

Done.
