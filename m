From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.scst: init at 3.8
Date: Wed, 06 Mar 2024 01:37:13 +0000
Message-ID: <293610.rc1513701632@nixpkgs.nixlore.dev>
In-Reply-To: <293610.patch.1afdea35d721@nixpkgs.nixlore.dev>
References: <293610@nixpkgs.nixlore.dev> <293610.patch.1afdea35d721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293610#discussion_r1513701632
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scst/default.nix b/pkgs/os-specific/linux/scst/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    done
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "SCST SCSI target subsystem and QLogic Fibre Channel HBA kernel modules";

```suggestion
    description = "SCST SCSI target subsystem and QLogic Fibre Channel HBA kernel modules";
```
