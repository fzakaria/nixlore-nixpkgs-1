From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Sat, 27 Dec 2025 10:01:55 +0000
Message-ID: <332296.rc2649064857@nixpkgs.nixlore.dev>
In-Reply-To: <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r2649064857
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,266 @@
> [...]
> +        description = "The address on which to listen for REST API requests";
> +        example = "::";
> +      };
> +
> +      listenPort = lib.mkOption {
> +        type = lib.types.port;
> +        default = 8081;
> +        description = "The port on which to listen for REST API requests. Warning: the web interface relie on this value being set to 8081";

```suggestion
        description = "The port on which to listen for REST API requests. Warning: the web interface relies on this value being set to 8081";
```
