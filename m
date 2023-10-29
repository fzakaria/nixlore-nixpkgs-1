From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Sun, 29 Oct 2023 10:10:40 +0000
Message-ID: <264087.rc1375407311@nixpkgs.nixlore.dev>
In-Reply-To: <264087.patch.c0846f900a71@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.patch.c0846f900a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1375407311
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/matter-server.nix b/nixos/modules/services/home-automation/matter-server.nix
> @@ -0,0 +1,123 @@
> [...]
> +      defaultText = "5580";
> +      description = "Port to expose the matter-server service on.";
> +    };
> +
> +    vendorId = mkOption {
> +      type = types.ints.u16;
> +      default = 4939; # Home Assistant
> +      defaultText = "4939 (Home Assistant)";

```suggestion
```

Same as above. Is there any point in offering the user a choice for `vendorId` and `fabricId`? We don't need to expose options prominently, if nobody is going to make use of them
