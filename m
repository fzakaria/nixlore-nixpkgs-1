From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nvidia: optionally disable setup commands for reverse sync
Date: Mon, 10 Jun 2024 14:55:28 +0000
Message-ID: <318521.rc1633397128@nixpkgs.nixlore.dev>
In-Reply-To: <318521.patch.d97c2abdad05@nixpkgs.nixlore.dev>
References: <318521@nixpkgs.nixlore.dev> <318521.patch.d97c2abdad05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318521#discussion_r1633397128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -206,6 +206,19 @@ in
>          option is supported is used
>        '';
>  
> +      prime.reverseSync.setupCommands.enable =
> +        (lib.mkEnableOption ''
> +          Configure the display manager to be able to use the outputs

```suggestion
          configure the display manager to be able to use the outputs
```
This should stay like this. mkEnableOption prepends ``Wether to`` and adds a ``.`` suffix.
