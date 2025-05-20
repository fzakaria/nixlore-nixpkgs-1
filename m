From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 2.3.0
Date: Tue, 20 May 2025 15:37:25 +0000
Message-ID: <404891.rc2098296520@nixpkgs.nixlore.dev>
In-Reply-To: <404891.rc2098011863@nixpkgs.nixlore.dev>
References: <404891@nixpkgs.nixlore.dev> <404891.rc2098011863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404891#discussion_r2098296520
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opencloud.nix b/nixos/modules/services/web-apps/opencloud.nix
> @@ -0,0 +1,206 @@
> [...]
> +        inherit (cfg) user group;
> +        mode = "0750";
> +      };
> +    };
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [
> +    christoph-heiss

Not really.
