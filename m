From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crproxy: init module crproxy
Date: Mon, 30 Dec 2024 13:39:05 +0000
Message-ID: <356098.rc1899550921@nixpkgs.nixlore.dev>
In-Reply-To: <356098.patch.e4e88dfeaf43@nixpkgs.nixlore.dev>
References: <356098@nixpkgs.nixlore.dev> <356098.patch.e4e88dfeaf43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356098#discussion_r1899550921
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crproxy.nix b/nixos/modules/services/networking/crproxy.nix
> @@ -0,0 +1,169 @@
> [...]
> +      '';
> +      description = "block message";
> +    };
> +
> +    blockIPList = mkOption {
> +      type = types.listOf types.str;
> +      default = [ ];
> +      description = "block ip list";

```suggestion
      description = "IP addresses which may not access the proxy.";
```
Please also make sure all descriptions start with a capital letter.
