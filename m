From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/lprint: Initial lprint service
Date: Sun, 16 Jun 2024 02:34:04 +0000
Message-ID: <317475.rc1641597377@nixpkgs.nixlore.dev>
In-Reply-To: <317475.rc1641596137@nixpkgs.nixlore.dev>
References: <317475@nixpkgs.nixlore.dev> <317475.rc1641596137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317475#discussion_r1641597377
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/lprint.nix b/nixos/modules/services/printing/lprint.nix
> @@ -0,0 +1,514 @@
> [...]
> +        User = "lprint";
> +        Group = "lprint";
> +      };
> +    };
> +
> +    users.users.lprint = {
> +      isSystemUser = true;
> +      home = "/var/lib/lprint";

That's an option? I'll do that then.
