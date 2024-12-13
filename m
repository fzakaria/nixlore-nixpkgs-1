From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nostr-rs-relay: init
Date: Fri, 13 Dec 2024 23:48:25 +0000
Message-ID: <365038.rc1884657434@nixpkgs.nixlore.dev>
In-Reply-To: <365038.patch.3d9112203798@nixpkgs.nixlore.dev>
References: <365038@nixpkgs.nixlore.dev> <365038.patch.3d9112203798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365038#discussion_r1884657434
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nostr-rs-relay.nix b/nixos/modules/services/web-apps/nostr-rs-relay.nix
> @@ -0,0 +1,100 @@
> [...]
> +        SystemCallArchitectures = "native";
> +      };
> +    };
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [
> +    felixzieger
> +    jb55

thanks!
