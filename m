From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Mon, 12 Feb 2024 15:32:08 +0000
Message-ID: <287236.rc1486351113@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1485892166@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1485892166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1486351113
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,383 @@
> [...]
> +          services.netbird.clients.work1.port = 51822;
> +        }
>        '';
>      };
>    };
>  
>    config = mkMerge [
> -    (mkIf cfg.enable {

nice find on that `meta.doc`, will also help me documenting the other PR I have opened :)
