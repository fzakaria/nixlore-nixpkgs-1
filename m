From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Sat, 20 Jan 2024 21:33:55 +0000
Message-ID: <277661.rc1460671803@nixpkgs.nixlore.dev>
In-Reply-To: <277661.rc1460621068@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev> <277661.rc1460621068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#discussion_r1460671803
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/handheld-daemon.nix b/nixos/modules/services/hardware/handheld-daemon.nix
> @@ -0,0 +1,43 @@
> [...]
> +      description = "Handheld Daemon";
> +
> +      wantedBy = [ "multi-user.target" ];
> +
> +      restartIfChanged = true;
> +
> +      serviceConfig = {
> +        ExecStart = "${ pkgs.handheld-daemon }/bin/hhd --user ${ cfg.user }";

What would that do?

Are you trying to make the rule reusable with other packages?

(This is my first nixpkg.)
