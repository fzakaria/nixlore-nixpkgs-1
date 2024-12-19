From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/actual: init at 24.10.1
Date: Thu, 19 Dec 2024 05:20:38 +0000
Message-ID: <347825.rc1891170336@nixpkgs.nixlore.dev>
In-Reply-To: <347825.patch.93af2d0523f4@nixpkgs.nixlore.dev>
References: <347825@nixpkgs.nixlore.dev> <347825.patch.93af2d0523f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347825#discussion_r1891170336
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/actual.nix b/nixos/modules/services/web-apps/actual.nix
> @@ -0,0 +1,121 @@
> [...]
> +      default = false;
> +      type = types.bool;
> +      description = "Whether to open the firewall for the specified port.";
> +    };
> +
> +    settings = mkOption {
> +      default = { };
> +      description = "Server settings, refer to (the documentation)[https://actualbudget.org/docs/config/] for available options.";

```suggestion
      description = "Server settings, refer to [the documentation](https://actualbudget.org/docs/config/) for available options.";
```
