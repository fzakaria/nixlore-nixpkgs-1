From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qgroundcontrol: init module
Date: Tue, 09 Jul 2024 21:21:24 +0000
Message-ID: <325880.rc1671254624@nixpkgs.nixlore.dev>
In-Reply-To: <325880.rc1671180791@nixpkgs.nixlore.dev>
References: <325880@nixpkgs.nixlore.dev> <325880.rc1671180791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325880#discussion_r1671254624
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/qgroundcontrol.nix b/nixos/modules/programs/qgroundcontrol.nix
> @@ -0,0 +1,55 @@
> [...]
> +        rules = lib.mkOption {
> +          description = ''
> +            udev rules for qgroundcontrol to access serial ports.
> +
> +            These are quite permissive and may not be suitable for systems with untrusted users.
> +            In that case, you may want to adjust these rules to only allow access to specific devices.
> +          '';
> +          type = lib.types.string;

The option's been removed
