From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torrentstream: init at 1.0.1.6
Date: Fri, 20 Oct 2023 07:53:55 +0000
Message-ID: <261745.rc1366609139@nixpkgs.nixlore.dev>
In-Reply-To: <261745.rc1366176744@nixpkgs.nixlore.dev>
References: <261745@nixpkgs.nixlore.dev> <261745.rc1366176744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261745#discussion_r1366609139
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/torrentstream.nix b/nixos/modules/services/torrent/torrentstream.nix
> @@ -0,0 +1,53 @@
> [...]
> +        ExecStart = (lib.getExe cfg.package);
> +        Restart = "on-failure";
> +        UMask = "077";
> +        StateDirectory = "torrentstream";
> +        DynamicUser = true;
> +      };
> +      environment = {
> +        WEB_PORT = (toString cfg.port);

Feel free to mark as resolved then!
