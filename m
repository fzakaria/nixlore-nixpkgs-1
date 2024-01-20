From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pyload: init module
Date: Sat, 20 Jan 2024 08:41:25 +0000
Message-ID: <276547.rc1460302004@nixpkgs.nixlore.dev>
In-Reply-To: <276547.rc1459984246@nixpkgs.nixlore.dev>
References: <276547@nixpkgs.nixlore.dev> <276547.rc1459984246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276547#discussion_r1460302004
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pyload.nix b/nixos/modules/services/networking/pyload.nix
> @@ -0,0 +1,145 @@
> [...]
> +        default = "localhost";
> +        example = "0.0.0.0";
> +        description = "Address to listen on for the web UI.";
> +      };
> +
> +      port = mkOption {
> +        type = types.port;
> +        default = 8000;

Yes, this is the default value from upstream...
